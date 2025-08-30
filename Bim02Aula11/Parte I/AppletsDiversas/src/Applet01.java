/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import java.applet.Applet;
import java.awt.Graphics;


/**
 *
 * @author MauricioAsenjo
 */
public class Applet01 extends Applet {

    /**
     * Initialization method that will be called after the applet is loaded into
     * the browser.
     */
    public void init() {
        // TODO start asynchronous download of heavy resources
    }
    // TODO overwrite start(), stop() and destroy() methods
    
    public int x = 0;

    public void paint(Graphics g)
    {
        g.drawString("Boa Noite!!!",10,10);
        g.drawString("Isto é um Applet",10,50);
        g.drawString("x = "+x,10,100);
    }

}
