import { Component } from '@angular/core';
import { ProductListingComponent } from './product-listing/product-listing.component';

@Component({
    selector: 'app-root',
    templateUrl: './app.component.html',
    styleUrls: ['./app.component.scss'],
    imports: [ProductListingComponent]
})
export class AppComponent {
  title = 'product-listing-mfe-remote-app';
}
