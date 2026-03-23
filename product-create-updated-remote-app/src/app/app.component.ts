import { Component } from '@angular/core';
import { ProductFormComponent } from './product-form/product-form.component';

@Component({
    selector: 'app-root',
    templateUrl: './app.component.html',
    styleUrls: ['./app.component.scss'],
    imports: [ProductFormComponent]
})
export class AppComponent {
  title = 'product-create-updated-remote-app';
}

