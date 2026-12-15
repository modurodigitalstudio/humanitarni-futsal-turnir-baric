import type { Metadata } from "next";
import "./globals.css";
export const metadata:Metadata={title:"Humanitarni futsal turnir za Barič",description:"Zvanični sajt humanitarnog futsal turnira za Barič — ekipe, grupe, raspored, rezultati i završnica."};
export default function RootLayout({children}:{children:React.ReactNode}){return <html lang="sr"><body>{children}</body></html>}
