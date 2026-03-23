import { Component } from '@angular/core';
import { FooterComponent } from './footer/footer.component';

@Component({
    selector: 'app-root',
    templateUrl: './app.component.html',
    styleUrls: ['./app.component.scss'],
    imports: [FooterComponent]
})
export class AppComponent {
  title = 'footer-remote-app';
}

