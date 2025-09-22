import { LightningElement, track } from 'lwc';
import getContacts from '@salesforce/apex/ContactController.getContacts';

export default class ContactList extends LightningElement {
    @track contacts = [];
    @track paginatedContacts = [];
    @track searchKey = '';
    currentPage = 1;
    pageSize = 5;

    connectedCallback() {
        this.fetchContacts();
    }

    fetchContacts() {
        getContacts({ searchKey: this.searchKey })
            .then(result => {
                this.contacts = result;
                this.currentPage = 1;
                this.updatePagination();
            })
            .catch(error => {
                console.error('Error fetching contacts', error);
            });
    }

    handleSearch(event) {
        this.searchKey = event.target.value;
        this.fetchContacts();
    }

    updatePagination() {
        const start = (this.currentPage - 1) * this.pageSize;
        const end = start + this.pageSize;
        this.paginatedContacts = this.contacts.slice(start, end);
    }

    nextPage() {
        if (this.currentPage < this.totalPages) {
            this.currentPage++;
            this.updatePagination();
        }
    }

    previousPage() {
        if (this.currentPage > 1) {
            this.currentPage--;
            this.updatePagination();
        }
    }

    get totalPages() {
        return Math.ceil(this.contacts.length / this.pageSize);
    }

    get disablePrevious() {
        return this.currentPage === 1;
    }

    get disableNext() {
        return this.currentPage === this.totalPages;
    }
}