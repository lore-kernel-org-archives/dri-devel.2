Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972A4606A330
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=microsoft-noreply@microsoft.com header.a=rsa-sha256 header.s=s1024-meo header.b=a1d/GI2r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E70F810F4C7;
	Mon, 14 Dec 2026 10:45:34 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11022094.outbound.protection.outlook.com
 [40.107.200.94])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EBA010F488
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 10:45:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gyaLRTCl8vu2R1YMAjy2INpGiTkeTkc4Yz6gjvjpv3iE2NXb3sXYmtY1jsrCGgs4xi4RSvsVePmevX3QCtF2xc5KT0A/FvmDvMVE+wC/AV1zHoKzxlvDz3lLJYZf2864HWK3n5fmeDk0DQT3YCEfqHqrxyOwgFg1d2R1L33GvgMGeMg5P0OGS6V5ifhvmqOJZUQIq/3HKPlBkhQ33ncK9MSPOo9cyrh+UXH8dxT3VQR2qU/E4NHHqxr/qUkA3GRmwNZ3/es80NM3uIlLUmFNyw7rIYxBgzpH+hgR7A6WfBNl0TSgr6ikqNirnqaTUd2qZxnfzRzCic+9ZiOq66elRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7k6mAKteHWkZ3LpRAS26Tm98h1jUEDe0Ml7MFSLVkMw=;
 b=pxah3sPkUBdc0z3Yj5GgKEDF3+XU8FHyMBtMcqEIAB79ri3V62/3j2KS2mKPpZzw0gW5HPMWLezIRbcqBI5cz790W47uHrGcb/8Q/A/LzKB7LHl6Px5vm8XCWZkNk3W/vrJ+KkxTEDQbYnwJDwKmQnsv02C4PFPpXzTzJMDD4KRoj2nn2h98DbheJUP5sDvbdiHgRpAeKZEhnFh1MB8sSa0D06yvzj7JRQ47ckKFIORzhgEQhi2X6jh3x6ws14Q+euOp0XRLsJgCmgh8jQSS7nsLRwyQXc/RzPo2RpBvGLtbsZ49YL32FYwc6Vl2ugf7qRmBNoZiUBrS9QbTWJotnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
Received: from outlook.office365.com (2603:10b6:8:2f::8) by
 BN8PR14MB4212.namprd14.prod.outlook.com with HTTP via
 DS7PR05CA0041.NAMPRD05.PROD.OUTLOOK.COM; Mon, 14 Dec 2026 10:45:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; d=microsoft.com; s=s1024-meo;
 c=relaxed/relaxed; i=microsoft-noreply@microsoft.com; t=1797245126;
 h=from:subject:date:message-id:to:mime-version:content-type;
 bh=7k6mAKteHWkZ3LpRAS26Tm98h1jUEDe0Ml7MFSLVkMw=;
 b=a1d/GI2rEbriWqgZMFPt7qhmjqDcJn5IiHxqgxsUl/U20FmdK7R1oY1eN3TUgIi6wwF8+FJzYQN
 xBW86YlyerXosawr6hrr4HMVtYNcFybgRJRirbulf1+M0bpc3ZdM9rxgZUSd5WmgVRRk5y2AOMa9x
 e6n4rDKSa76ZFRIYDIc=
From: Microsoft <microsoft-noreply@microsoft.com>
Date: Mon, 14 Dec 2026 10:45:26 +0000
Subject: Finish creating your account
Message-Id: <nam-cu10_d95d7f8b-4e14-4cbb-ae33-e4717e504bec@meo-prod.az.westus2.microsoft.com>
To: dri-devel@lists.freedesktop.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="=-iUpFGyFIG/YbCnbgERNkpQ=="
X-MS-PublicTrafficType: Email
client-request-id: b2ee7b8d-dab1-4d2f-a833-fd5abbd546e9
request-id: 016c6a19-d599-b309-5aef-6a3c4106dd6c
X-MS-TrafficTypeDiagnostic: BN8PR14MB4212:EE_MeoEmail
X-MS-Exchange-SenderADCheck: 0
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7149299003|61400799027|69100299015|3109299003|7049299003|376014|586017|34036016|5143699018|19003699004|261009223027099003|8096899003|4076899003|6143699003|13003099007|16102099003|18002099003|56012099006|261028144727099003|261019141927099003|261019143827099003|261026121527099003|261019150727099003|261019132127099003|261026140227099003|261022113327099003|261022105027099003|10067099003|7146999003;
X-Microsoft-Antispam-Message-Info: M6GSnswx4gMmq/z8rV+WZZ893eEyp7Y8w/RPAyLBTscIkebGF13DfjTFpp1OO6X6xoEgLIm6x28NJbdrOYLo8UhQTEK9y071Re6SB7ZcKGhGUQQjC4FXDMT4Oe2xcMXSo8hnMWlwHZ/gUZ9wB1+YKkKv19ZR+rSLlguorczclXVw2x8Np1oco3CjrgiZSN8ULoViYWRa/HXQefGZGRpMT6e42odHrcYDJXvfaPVUT4k08RvbXdW3Gbh44V4By20SY2QcdOch7XyR/tY3k43o7+WZlG7GOYva31gbwMXdctFLSUxSg4wSHi0/y8Sk6o84Sk0OVF5LAUA2MlY/JTVdGH3Du8+g/V2J4d6YnRuTcKZGY+TTszAKQ8c+TxtawLfMODYsaHP+WiUYbkEvlOaY+/4N1Jx4KxR7lyavOZj15L6X8F6a6safaA56OuQgDX0j1+Z1aJJ5vqX/ugIC4JqlcKTscYa2kOyLp81U8T0HcuDoNYwaYYFoBqNBd8+U53Tw4q0Sid3oG54IqGW92ddQeUJtQVhnWCaGwlqEL3iy0ZF7RJU3K0Y+dl4YGRYC2evgNb/sMz+Yru0FYl5fBeh5UDmrPIgQPEL/n7aPG/yNaB0LIVmTj0G/4yBYVRFSr6rEXOZN++Gqv1FmfqZEHwT7D96TpC6NZgCsurfkhoau7ABkavK0LaFvmg6B33xjj8KysboCXZqQrlCGtTfx/PN0Rm76lw5OUDyYAGkDhe/c7y0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7149299003)(61400799027)(69100299015)(3109299003)(7049299003)(376014)(586017)(34036016)(5143699018)(19003699004)(261009223027099003)(8096899003)(4076899003)(6143699003)(13003099007)(16102099003)(18002099003)(56012099006)(261028144727099003)(261019141927099003)(261019143827099003)(261026121527099003)(261019150727099003)(261019132127099003)(261026140227099003)(261022113327099003)(261022105027099003)(10067099003)(7146999003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JXBAJEWGZNlE+afG/MgTdvAnkyOOmZO5CAJsSd/cN0oKB6n3i8Ja9GGLaj1pzepWjvt0e613dfYT85FJXcQMdmxpgJrLkAMr4ZL4Rq8yjDFJ6l+GB870kiHfGKPt+h1yUjBMCR5GGxYEJoWzPJHj3wz0Ujvd7wgFuYABbWcGpLPM1IYjdACfjBYBWgcsMWqYBP6qGt1ago3Uv3xI/qrVqacCw0tQwjI9aVryfNaT4VnL5kLKaDW/MS25ya5HT1jNyrqJlWkYh24cAAuGqYzGXCeRhk1dR6RrnBgYDXgfzTA8oZcpSx90Xa9mlC5gova51lYvs2EjST/9pY3L+YO/K18FXZM7vvZq1hE9rrAjK3bARNM9YWw4VhMMvmJAyoQv31hlSSkjdt4FpHe9nBUejH2s+KkOnKLRG0u5vZ/yF3qXm3Vj2oRHZtfcDG+jGkH27WQPhE2l2b+hle4dcpDux94/WKrD7JQFdRSDlJP6YIpyceC9qsR/9dpeGW8QwTwiBB0eX+ezAudaHrYZTbB8UUa1NPah/peYhdrk+cCp1NXYuuuEknQkSZh9EZLfTRVPo5/pR26sADOdrfbof54HFYw2AlX9rjha5kk50saMuGW5fPv587sdwVuWVC52ke6Xu1Y9rpB82Ekw2yVL1YVXxQ==
X-OriginatorOrg: meonam02exo.onmicrosoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: HttpSubmission-BN8PR14MB4212
X-MS-Exchange-CrossTenant-Id: 539d1c17-6213-4949-ab0d-810693686398
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:45:26.6261 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b81e698f-4643-42c2-ba68-08df59cf5d40
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR14MB4212
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=0.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_FONT_LOW_CONTRAST,HTML_IMAGE_RATIO_08,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,TVD_PH_BODY_ACCOUNTS_PRE
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--=-iUpFGyFIG/YbCnbgERNkpQ==
Content-Type: text/plain; charset=utf-8


Microsoft header logo
Finish creating your account with your verification code
========================================================

Here is your verification code for Microsoft:


281853
------

To finish creating your account, enter this code on the sign-up page.

Privacy Statement
https://go.microsoft.com/fwlink/?LinkId=521839

Microsoft Corporation, One Microsoft Way, Redmond, WA 98052

Microsoft footer logo
--=-iUpFGyFIG/YbCnbgERNkpQ==
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html lang=3D"en-us" xmlns=3D"https://www.w3.org/1999/xhtml" xmlns:o=3D"urn=
:schemas-microsoft-com:office:office"><head>
    <meta charset=3D"utf-8">
    <meta name=3D"viewport" content=3D"width=3Ddevice-width,initial-scale=3D=
1, maximum-scale=3D1.0">
    <meta name=3D"x-apple-disable-message-reformatting">
    <meta http-equiv=3D"X-UA-Compatible" content=3D"IE=3Dedge">
    <meta name=3D"eventId" content=3D"commerce-commercial-stores-signup-ux-=
verification-code">
    <meta name=3D"messageId" content=3D"d95d7f8b-4e14-4cbb-ae33-e4717e504be=
c">
    <meta name=3D"cloud" content=3D"AZ">
   =20
   =20
   =20
    <title>
        Finish creating your account=20
    </title>
    <style id=3D"mediaqueries">.desktop {
  display: table;
}

.mobile {
  display: none;
}
.mobile th, .mobile td {
  display: block !important;
  border-bottom: none !important;
}

@media screen and (min-width: 640px) {
  .desktop {
    display: table !important;
  }
  .mobile {
    display: none !important;
  }
}
@media screen and (max-width: 640px) {
  .object-table {
    width: 100%;
  }
  .desktop {
    display: none !important;
  }
  .desktop-only {
    display: none !important;
  }
  .mobile {
    display: block !important;
  }
  .mobile th {
    display: block !important;
    border-bottom: none !important;
  }
  .object-table th {
    width: 100% !important;
    padding-bottom: 0px !important;
    padding-top: 6px !important;
    border-top: 0px !important;
  }
  .object-table td {
    width: 100%;
    display: block;
    border-bottom: none !important;
    border-top: none !important;
  }
  .object-table td::before {
    content: attr(data-label);
  }
  .object-table thead {
    display: none !important;
  }
  .object-table span {
    font-weight: 400 !important;
    margin: 8px 0px 0px;
    display: block !important;
  }
  .nameValueList th, .nameValueList td {
    display: block;
  }
  .nameValueList {
    width: 100% !important;
  }
  .nameValueList tr:first-child td {
    border-top: 0px solid #c9c9c9 !important;
  }
  .nameValueList tr:last-child th {
    border-bottom: 0px solid #c9c9c9 !important;
  }
  .nameValueList tr:not(:first-child) td {
    border-top: 0px solid #c9c9c9 !important;
  }
  .nameValueList td {
    border-top: 0px solid #c9c9c9 !important;
    padding-top: 0px !important;
    width: calc(100vw - 64px) !important;
  }
  .nameValueList th {
    padding-bottom: 0px !important;
    width: calc(100vw - 64px) !important;
  }
}
@media only screen {
  a[x-apple-data-detectors] {
    color: #323130 !important;
    text-decoration: none !important;
    font-size: inherit !important;
    font-family: inherit !important;
    font-weight: inherit !important;
    line-height: inherit !important;
  }
}</style>
    <!--[if mso]>
            <style class=3D"inject">
                table {border-collapse:collapse;border-spacing:0;border:non=
e;margin:0;}
                div, td {padding:0;}
                div {margin:0 !important;}
                table.mobile {
                    display: none !important
                }
                a {text-decoration: none;}
                a {color: '#0078D4'}
                .secondary a { padding: 12px 20px !important;}
                li {
                    text-align:-webkit-match-parent;
                    display:list-item;
                    text-indent: -1em;
                    margin-left: 24px;
                }
                .desktop {
                    display: block !important;
                }

                .footerRow {
                   .link {
                        text-decoration: underline !important;
                    }
                }
                .nameValueList, .object-table, div.html table {
                    color: #323130;
                    border-collapse: collapse;
                    width: 100%;
                    margin: 16px 0px;

                    th {
                        text-align: left;
                    }

                    th, td {
                        border-collapse: collapse;
                        padding: 4px 8px 4px 0px;
                        vertical-align: top;
                    }

                    td {
                        font-weight: 400;
                    }

                    .iconImage {
                        height: 14px !important;
                        width: 14px !important;
                    }
                }
                p.breakWord, ul.breakWord li, ol.breakWord li, table.breakW=
ord td, a {
                     word-break: break-word !important;
                     hyphens: auto;
                    -ms-word-break: break-word !important;
                }
                .emailBody h1, .emailBody h2, .emailBody h3, .emailBody h4,=
 .emailBody h5, .emailBody b, .emailBody .nameValueList th, .emailBody .obj=
ect-table th, .emailBody div.html table th, .header-right-column, .ctaButto=
n strong {
                    font-family: Segoe UI Semibold, Segoe UI, Roboto, "Helv=
etica Neue", Arial, sans-serif !important;
                    font-weight: 400 !important;
                }
                .emailBody .iconImage{
                    display: block;
                    padding-right: 8px;
                    vertical-align: middle;
                }
            </style>
            <noscript>
                <xml>
                    <o:OfficeDocumentSettings>
                    <o:PixelsPerInch>96</o:PixelsPerInch>
                    </o:OfficeDocumentSettings>
                </xml>
            </noscript>
            <![endif]-->
</head>
<body style=3D"margin:0;padding:0;word-spacing:normal;background-color:#fff=
fff;">
    <div class=3D"preheader" style=3D"font-family: Segoe UI, SegoeUI, Robot=
o, &quot;Helvetica Neue&quot;, Arial, sans-serif;display: none;visibility: =
hidden;opacity: 0;color: #f4f4f4;height: 0;width: 0;line-height: 1px;font-s=
ize: 1px;max-height: 0;max-width: 0;overflow: hidden;mso-hide: all">Get you=
r verification code and enter it on the sign-up page.&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</div>
    <div class=3D"wrapper ltr" dir=3D"ltr" role=3D"article" aria-roledescri=
ption=3D"email" lang=3D"en" style=3D"font-family: Segoe UI, SegoeUI, Roboto=
, &quot;Helvetica Neue&quot;, Arial, sans-serif;text-size-adjust: 100%;-web=
kit-text-size-adjust: 100%;-ms-text-size-adjust: 100%;background-color: #ff=
ffff">
        <table role=3D"presentation" style=3D"font-family: Segoe UI, SegoeU=
I, Roboto, &quot;Helvetica Neue&quot;, Arial, sans-serif;width: 100%;border=
: none;border-spacing: 0">
            <tbody><tr>
                <td align=3D"center" style=3D"padding:0;">
                    <!--[if mso]>
                <table role=3D"presentation" role=3D"presentation" align=3D=
"center" style=3D"width:600px;">
                    <tr>
                        <td>
                            <![endif]-->
                    <table role=3D"presentation" class=3D"emailMessage defa=
ult" style=3D"font-family: Segoe UI, SegoeUI, Roboto, &quot;Helvetica Neue&=
quot;, Arial, sans-serif;max-width: 640px;margin: auto;width: 100%;border: =
none;border-spacing: 0;text-align: left;font-size: 16px;line-height: 22px;c=
olor: #363636">
                       =20
                        <tbody><tr class=3D"headerRow" style=3D"padding: 24=
px;font-size: 18px;font-weight: 600;line-height: 61px">
    <td style=3D"direction: ltr;padding: 20px 24px;border-spacing: 0">
        <table role=3D"presentation" style=3D"font-family: Segoe UI, SegoeU=
I, Roboto, &quot;Helvetica Neue&quot;, Arial, sans-serif">
            <tbody><tr style=3D"color: #6A6A6A">
                <th align=3D"left" class=3D"headerLogo" valign=3D"middle" s=
tyle=3D"text-decoration: none;padding: 20px 0px">
                    <img height=3D"21" width=3D"auto" src=3D"https://images=
.ecomm.microsoft.com/cdn/mediahandler/azure-emails-templates/production/sha=
red/images/templates/shared/images/logos/microsoft-logo-2x.png" alt=3D"Micr=
osoft header logo" class=3D"microsoft" style=3D"border: none;text-decoratio=
n: none;color: #363636;height: 21px;width: auto;display: block;border-width=
: 0" border=3D"0">
                </th>
        </tr></tbody></table>
    </td>
</tr>
                       =20
                        <tr class=3D"bodyRow">
                            <td style=3D"padding: 0px 24px; font-size: 0; b=
ackground-color: #ffffff; border-bottom: 1px solid #f0f0f5; border-color: r=
gba(201,201,207,.35);">
                                <!--[if mso]>
            <table role=3D"presentation" role=3D"presentation" width=3D"100=
%">
                <tr>
                    <td style=3D"padding-bottom:20px;" valign=3D"top">
                    <![endif]-->
                                <div class=3D"emailBody" style=3D"font-fami=
ly: Segoe UI, SegoeUI, Roboto, &quot;Helvetica Neue&quot;, Arial, sans-seri=
f;display: inline-block;width: 100%;vertical-align: top;margin-bottom: 12px=
;font-size: 14px;line-height: 22px;min-height: 36px;color: #323130;overflow=
-wrap: break-word;-ms-hyphens: none;hyphens: none">
                                    <h1 style=3D"margin-top: 0px;word-break=
: keep-all;hyphens: none;line-height: 36px;margin-bottom: 16px;color: #1110=
0F;font-size: 28px;font-weight: 600;text-transform: none;font-family: Segoe=
 UI Semibold, SegoeUISemibold, Segoe UI, SegoeUI, Roboto, &quot;Helvetica N=
eue&quot;, Arial, sans-serif">Finish creating your account with your verifi=
cation code </h1>
                                    <p style=3D"font-family: Segoe UI, Sego=
eUI, Roboto, &quot;Helvetica Neue&quot;, Arial, sans-serif;margin-top: 0;wo=
rd-break: keep-all;-ms-word-break: keep-all;font-weight: 400;line-height: 2=
0px;font-size: 14px;margin-bottom: 12px">Here is your verification code for=
 Microsoft:<br></p>
                                    <h2 style=3D"font-weight: 600;margin-to=
p: 0px;font-family: Segoe UI Semibold, SegoeUISemibold, Segoe UI, SegoeUI, =
Roboto, &quot;Helvetica Neue&quot;, Arial, sans-serif;word-break: keep-all;=
hyphens: none;line-height: 32px;font-size: 24px;margin-bottom: 16px">281853=
</h2>
                                    <p style=3D"font-family: Segoe UI, Sego=
eUI, Roboto, &quot;Helvetica Neue&quot;, Arial, sans-serif;margin-top: 0;wo=
rd-break: keep-all;-ms-word-break: keep-all;font-weight: 400;line-height: 2=
0px;font-size: 14px;margin-bottom: 12px">To finish creating your account, e=
nter this code on the sign-up page.</p>
                                </div>
                                <!--[if mso]>
                    </td>
                </tr>
            </table>
            <![endif]-->
                            </td>
                        </tr>
                       =20
                       =20
                        <tr class=3D"footerRow">
    <td class=3D"footerContainer" style=3D"direction: ltr;padding: 23px 24p=
x 24px 24px;font-size: 12px;background-color: #F0F0F0;color: #484644;line-h=
eight: 10px">
       =20
        <p style=3D"font-family: Segoe UI, SegoeUI, Roboto, &quot;Helvetica=
 Neue&quot;, Arial, sans-serif;color: #484644;font-weight: 400;font-size: 1=
2px;line-height: 16px;mso-margin-top-alt: 0px;mso-margin-bottom-alt: 12px;m=
argin-top: 0px">
            <a class=3D"privacyStatement link" href=3D"https://nam.safelink=
.emails.azure.net/redirect/?destination=3Dhttps%3A%2F%2Fgo.microsoft.com%2F=
fwlink%2F%3FLinkId%3D521839&amp;p=3DbT1kOTVkN2Y4Yi00ZTE0LTRjYmItYWUzMy1lNDc=
xN2U1MDRiZWMmdT1hZW8mbD1md2xpbms%3D" target=3D"_blank" title=3D"Privacy Sta=
tement" style=3D"font-family: Segoe UI, SegoeUI, Roboto, &quot;Helvetica Ne=
ue&quot;, Arial, sans-serif;color: #484644;text-decoration: underline;margi=
n-top: 0px;margin-bottom: 12px;display: inline">Privacy Statement</a>
        </p>
            <p class=3D"address" style=3D"font-family: Segoe UI, SegoeUI, R=
oboto, &quot;Helvetica Neue&quot;, Arial, sans-serif;color: #484644;font-we=
ight: 400;margin-top: 8px;margin-bottom: 12px;font-size: 12px;line-height: =
16px;mso-margin-top-alt: 8px;mso-margin-bottom-alt: 12px">
                Microsoft Corporation, One Microsoft Way, <span class=3D"no=
-wrap">Redmond, WA 98052</span>
            </p>
        <img height=3D"21" width=3D"" class=3D"logo-microsoft" src=3D"https=
://images.ecomm.microsoft.com/cdn/mediahandler/azure-emails-templates/produ=
ction/shared/images/templates/shared/images/logos/microsoft-logo-2x.png" al=
t=3D"Microsoft footer logo" style=3D"direction: ltr;height: 21px;display: b=
lock;border-width: 0" border=3D"0">
        <img height=3D"" width=3D"" src=3D"https://nam.safelink.emails.azur=
e.net/trackingpixel/?p=3DbT1kOTVkN2Y4Yi00ZTE0LTRjYmItYWUzMy1lNDcxN2U1MDRiZW=
MmdT1hZW8%3D" alt=3D"" role=3D"presentation" style=3D"direction: ltr;positi=
on: absolute">
    </td>
</tr>
                    </tbody></table>
                    <!--[if mso]>
                        </td>
                    </tr>
                </table>
                <![endif]-->
                </td>
            </tr>
        </tbody></table>
    </div>

</body></html>=

--=-iUpFGyFIG/YbCnbgERNkpQ==--
