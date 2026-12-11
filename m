Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12A9606A686
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BE1Rhngo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0EEA011329B;
	Fri, 11 Dec 2026 09:31:45 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012041.outbound.protection.outlook.com
 [40.107.200.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC68D11329B
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:31:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LehtacoI2pexP3X4X9RoeHrBZFMlpDwtgplDPgOtBZ8sLBnwja5Q+aVI3+g3h5ToRXl81SVd53s2H6JkaZ5/tMdMrZa/CeLr8LGzswCE3xNXBoI8/PJikhjtNzu4j4sCObrxfjikLZfu+zGKXTiHhkTEtv705hj1Fu+87uuEBhxfFars2z64bu0EdHHJX3u35+vyXX29WkPCckH6yOtp1ogpdqfzSf96saEhCsUR9pCMOHbkTkY8VKKI4rbc8qS5ndCYjp5af3pXALPRZJbWTXdAceyirHWOC2IHP0bfDvlZtHBG6mkJNHT05nkGFS7IqpDsIRr6m1BOwpymYfFM4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kemIGWSfu7RWDcfIb/QLNvNiNyjebzM+R9nz9GEBw2c=;
 b=t5gHC1nr9bGTXotUx2MMdfzYQ8fFaSwXRb/oBoyLTUIWTY7QqWFcNCxR94gB9rOrTY47BVce6oFTdwpbSV14gZpOuZJmDw1wiHIw+LtMAPjzqorOZVxrdbl7Qu9yTlpTyayS5L1hZzdwsevkCujdYvKP68Jhm8N1mWmeF62StYnsCr21lzVkq0YuWV50K353UsgICgl//K109k8uhcsz4EVdtdtusRa9BjM4SPtwJNMtTf9/XvqjZMTnp/30dmZt4OW4cPpndu8D2tiuQpSwHB+9NoFVNDNn4WOyRnaOimHQ3sSvfznpgV+T4bBiHviKjfBK6I/qb7pERE6AN+drWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kemIGWSfu7RWDcfIb/QLNvNiNyjebzM+R9nz9GEBw2c=;
 b=BE1RhngofzEycR4iO2qeX0SlqOLV+H7wi0AuOBWbfsM2BJSLsEDCepEPs4U91pWOiF9LJLoUtoEV23PCOGnxMqM2fv6aWoGy3Shz4pmLdZE4OJtyACq2xsHm/5hHnPbhcKNwAX7psSNYqYcH/Fxq03/MWkBYsGVA2dpb6Sz8SKAszMzLOOGRs87/9PLFk8p7anX2W0vwimedG3HpIrWx2Q3J8cRELHiTxWP3CnIlwfeXt1A0KaFDVycQORxe1tDhooQqkDvbU19eh5b7/x82iSeBH+l7U6aJIoUBsZ71ZD3qfk7wvym5kucivsMz/X1OCkGoXjozuIvdAV04tscaNg==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by BN7PPFDE2ACDA69.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6e6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 09:31:35 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 09:31:35 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: "jgg@ziepe.ca" <jgg@ziepe.ca>, Yishai Hadas <yishaih@nvidia.com>,
 "sumit.semwal@linaro.org" <sumit.semwal@linaro.org>, "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>, "virtualization@lists.linux.dev"
 <virtualization@lists.linux.dev>, "linux-media@vger.kernel.org"
 <linux-media@vger.kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "linaro-mm-sig@lists.linaro.org"
 <linaro-mm-sig@lists.linaro.org>, "linux-cxl@vger.kernel.org"
 <linux-cxl@vger.kernel.org>, Manish Honap <mhonap@nvidia.com>
Subject: RE: [PATCH v2 7/9] vfio/pci: Take a list of excluded ranges in
 vfio_pci_core_do_io_rw()
Thread-Topic: [PATCH v2 7/9] vfio/pci: Take a list of excluded ranges in
 vfio_pci_core_do_io_rw()
Thread-Index: AQHdhX7kbFcAToVc802toUmMo4zwmrdTkAYAgAQC4jA=
Date: Fri, 11 Dec 2026 09:31:35 +0000
Message-ID: <IA1PR12MB903060E949B705DE184C06A1BD532@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-8-mhonap@nvidia.com>
 <20261208195126.53254ac8@jic23-hlaptop>
In-Reply-To: <20261208195126.53254ac8@jic23-hlaptop>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|BN7PPFDE2ACDA69:EE_
x-ms-office365-filtering-correlation-id: 92440795-ca1c-4b58-b017-08df57698c91
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|5023799004|56012099006|22082099003|18002099003|38070700021|261022105027099003|10067099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003;
x-microsoft-antispam-message-info: ApRnFHMumK/vXlzlhQa8hFgb61v0f4lBl/4KTiuhkn6RO7XHMRl8dM9ryRbWLhCEOE+ySIlK3myIXETST6YxLzSIJPA8PZsUQ9NP+uK5hTY5VrP0oBi0VEHDpBsgxjcE8OEXO39XtBP7i29WySWcVWmVSLLJ530jj51qDOOZOKAmHZ1l/tSJ+nC7BkeGWuzrQq3hnmUvnoYp2uNWHkFh2BcNcuXH3BpPV/JDuMX7bYE4PHXnhTXObGl4nWA8fOWmn1ZMxIV3g5BlZIXQHxFaVr0MFqC3Vujy5sBZwiRtpgXnLKcfUH02m8h7GurEHids6/9y28Np87R9QZo3YrzXKQp67YalLNHL6rE+ZMnYxZLOhwDEU2hLyd18pLEPcS7vLL7/UGkcDndoHaz/dAEH9/ejJxOU+li8JioDkEKuBEqwQYDyI5JCCkiCYcrGNhRSffV+NMdQi6MoZeBPhyuxEaSq8f9MWwCZEh5A47lEYwtIsklEVPolV4tUzF0olPDC17rXEs8L7sYad8Zt43ekg3JRWpTI1TXNOidLHAU1nrmSpL3ZxvljwiH2VerzcWn5A/6GIE7dlQIdW78AMOr9qLmzU9FB76zh7icezr3d5uTy5L3nmwzPRuZXr7GET9nVXN5BBLXMeo9dWI/DS+Ih3ABLEw4mLxn0Ur1VngF+//OLahExojfuznXJbPLraTbPb3n7i2XCynCzmRlh0Tpm93VBcwQrh49H4GU4HN/bDCk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB9030.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(5023799004)(56012099006)(22082099003)(18002099003)(38070700021)(261022105027099003)(10067099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?e2nnwhjLUQ7wyE0oyRoA95gXUt/FmJG2j5MKy1W9xwhjkFU8YyLDd/F3C5pC?=
 =?us-ascii?Q?WjrolkmAEHHooq1XhTMxqHlXjniVs1KDnkJvTtVEBeqNy3cyRX9d/cmodEwQ?=
 =?us-ascii?Q?gfl6XD3EUin3Rr4MLJPf9+PboOYE7mpINCFq4QvBtWhjwv2QUTDfpqE2bLXc?=
 =?us-ascii?Q?aIlGqE4ofA0PkZ7qB17VLYlFf9LcDIS4urdSYfjq3ezfn560WFDuCR+xbVls?=
 =?us-ascii?Q?8VISiyWqZDNNYMsAl5mcjv4DPNqD0xn4QTDkZU2U2QeqDELF+TdSdLQ5Pgza?=
 =?us-ascii?Q?ovHK3ucW7Ly2HNVM5/oKsgImYKYujQd/c98H1IqbjamPCSLfzvZ6MmnV5yZ0?=
 =?us-ascii?Q?59stsDVpf6mRWf4NL/cMpyyDRXGmvEA1aLwxeAJC3qSe98jukqE3763lz+Jv?=
 =?us-ascii?Q?fxaqXEpOXl4lCzvtpjl0LgGd8DhyYyxETjvGKQuX4qk9OfIhZW2O9DuS42ry?=
 =?us-ascii?Q?X5X/v+dSX6xUbLzffq5nMaQ6JVdQBsLusAWJ/GYzXR+VEKEaDUvtcu3lasx4?=
 =?us-ascii?Q?Dq91gOo53SZJnnBheFc3WmxxoGWNdP6L0GjxwpXAfYyw2dU0zDrNT9zgcZ5P?=
 =?us-ascii?Q?dWvQ31rLwSTmKNQNSpEtSzuM9wGsTelPVCDmgUpt4g9GNBtwpZnwtfblE6b6?=
 =?us-ascii?Q?klQq2IE8wY1Ay77YX/L1thlxv6YvJb7G1l6Ufnf8+sWPwJRa+ivIMlDRBHok?=
 =?us-ascii?Q?yqxHJ7Q9kZcTSqH4OI5NhZS+Vq64kJP2LDJfRxRG6n06VwZunUzogf0cRq/U?=
 =?us-ascii?Q?Sk4zbweU/zojlhFWhAAbpsPgeTslxkx8uQ6yZVX6Po8/ARuSvpAHb7ac+II7?=
 =?us-ascii?Q?iX9U7c83WEmhUFDxls4O8+/sm9PeD/fum+fLZWeJcYesnj310hPeIcwS5zSo?=
 =?us-ascii?Q?nDfDe2AjkGe+N2iDpT0PXB9VblX+FldoMy4SQ/CTX2uJa7UytvJrHknP2nbm?=
 =?us-ascii?Q?yU+F8HUifHEVzzBKfG0dnboM4tUHfCInzkPBHt/xHGaQ9n1fuDGnIYUj+vrZ?=
 =?us-ascii?Q?tBKFSoGBEfTneDtPD/EmxuTqF9RO4EtGsRQ0RLTI/5dpl6vnKyqyV374H26F?=
 =?us-ascii?Q?+0ytP3tLrimuB+T590OBF7slhXcjCIQ7fL1uDZsqo5/tZdh7A+YtqouV6zVf?=
 =?us-ascii?Q?3tFwNPjbDhFu2tnDKEYzfA72Qrsp32jIScySsWAwL7dYVT+BGMu2/hMd0h47?=
 =?us-ascii?Q?cnOf1JksVFNYjDKQsTKm5LTtTph6VVjT8c39MEZllukWFVvUITqiCH4d2214?=
 =?us-ascii?Q?UjbthLwm9kZsYA1upibTxkBtVKtFVk0BJNHgCnbgt7nuFRzWcThJRu7FZUm3?=
 =?us-ascii?Q?P+PHQujmL9ojKBhXXWhZFG9YtCdirfDLyN2hieVEfvjM6OFLxMFtSTPxqqxW?=
 =?us-ascii?Q?fSneo2CQdd9YNAm1dAdsrjO+W7RogZb75haTw/1Ux1TEjo4/O1w3P/Lok5ch?=
 =?us-ascii?Q?L2xzHXhj0e4w5RQ7t33Dug7ptMdiS89JdBMkgdvH/ff6a1EGYnnDXbpbloCQ?=
 =?us-ascii?Q?qX67YZV8D70vahqE5/AAFBcEiS4ycdNDY6CwiLMVHgeqpAj8zVGi1pGsvn20?=
 =?us-ascii?Q?kgYBt0QXh1Kt7SvOKoXDDajlJ9PXFS0EiLSPcqq8qra43zIEnp48A3eHZbbH?=
 =?us-ascii?Q?C4ppqGzFqUPcPCMQaD3GPXtOdGsUlJMLd1tlTGgluJ+5D1lIFojY7ZgRXB+U?=
 =?us-ascii?Q?FNw1kcm6o6e3HeQ6BA7Z7YeWcfrIstMwDciAooKo/BUhjlJL?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9030.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92440795-ca1c-4b58-b017-08df57698c91
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 09:31:35.1414 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: T0lnuK9lMx3VJQaaBm7B5vV8uyf+BD3Jv+dSDtXhw5iJmqJjd3Td3jr4rub8pwDwufuYwusEwPtG51Mm9pbuNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFDE2ACDA69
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Jonathan Cameron <jic23@kernel.org>
> Sent: Wednesday, December 9, 2026 1:21 AM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: jgg@ziepe.ca; Yishai Hadas <yishaih@nvidia.com>;
> sumit.semwal@linaro.org; kvm@vger.kernel.org; virtualization@lists.linux.=
dev;
> linux-media@vger.kernel.org; dri-devel@lists.freedesktop.org; linaro-mm-
> sig@lists.linaro.org; linux-cxl@vger.kernel.org
> Subject: Re: [PATCH v2 7/9] vfio/pci: Take a list of excluded ranges in
> vfio_pci_core_do_io_rw()
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Sun, 6 Dec 2026 18:08:41 +0530
> <mhonap@nvidia.com> wrote:
>=20
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > vfio-cxl will exclude the HDM decoder registers of a CXL device from
> > writes only, in a BAR that can also hold the MSI-X table.
> >
> > Take a list of struct vfio_pci_excluded_range, sorted by start, in
> > place of the single range. Each entry says whether reads, writes or
> > both are excluded. vfio_pci_bar_rw() passes a one-entry list built on
> > the stack; VGA and nvgrace-gpu pass NULL.
> >
> > No functional change.
> Same thing about blank lines.

Ack. I will update this.

>=20
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
>=20
> See below.  This needs series need restructuring. Look to avoid churn whe=
re at
> all possible. Currently you modify the same code 3 times.
>=20
> > ---
> >  drivers/vfio/pci/vfio_pci_rdwr.c | 71 +++++++++++++++++++++-----------
> >  include/linux/vfio_pci_core.h    | 11 ++++-
> >  2 files changed, 58 insertions(+), 24 deletions(-)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c
> > b/drivers/vfio/pci/vfio_pci_rdwr.c
> > index b5d54b818b29..66616dfbe63e 100644
> > --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> > +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> > @@ -172,40 +172,61 @@ static ssize_t __vfio_pci_do_io_rw(struct
> vfio_pci_core_device *vdev,
> >       return done;
> >  }
> >
> > +static int vfio_pci_fill_reads(char __user *buf, size_t len) {
> > +     u8 val =3D 0xFF;
> > +     size_t i;
> > +
> > +     for (i =3D 0; i < len; i++)
>=20
>         for (size_t i =3D 0; i < len; i++)
>=20
> now acceptable in kernel and cleans this up a touch.

Okay, I will update this.

>=20
> > +             if (copy_to_user(buf + i, &val, 1))
> > +                     return -EFAULT;
> > +
> > +     return 0;
> > +}
> > +
> >  /*
> >   * Read or write from an __iomem region (MMIO or I/O port) with an
> > optional
> > - * excluded range which is inaccessible.  The excluded range drops
> > writes and
> > - * fills reads with -1.  This is intended for handling MSI-X vector
> > tables and
> > - * leftover space for ROM BARs.
> > + * list of excluded ranges, sorted by start and not overlapping.  A
> > + range
> > + * excluded from the access drops writes and fills reads with -1.
> > + This is
> > + * intended for handling MSI-X vector tables and leftover space for RO=
M
> BARs.
> >   */
> >  ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool
> test_mem,
> >                              void __iomem *io, char __user *buf,
> >                              loff_t off, size_t count,
> > -                            const struct range *excluded, bool iswrite=
,
> > +                            struct list_head *excluded, bool iswrite,
> >                              enum vfio_pci_io_width max_width)  {
> > +     u32 flag =3D iswrite ? VFIO_PCI_EXCLUDE_WRITE :
> VFIO_PCI_EXCLUDE_READ;
> > +     struct vfio_pci_excluded_range *x;
> >       u64 pos =3D off, end =3D off + count;
> >       ssize_t ret;
> >       size_t len;
> >
> > -     if (excluded && excluded->start < end && excluded->end >=3D pos) =
{
> > -             if (pos < excluded->start) {
> > -                     len =3D excluded->start - pos;
> > -                     ret =3D __vfio_pci_do_io_rw(vdev, test_mem, io, b=
uf, pos,
> > -                                               len, iswrite, max_width=
);
> > +     if (!excluded)
> > +             return __vfio_pci_do_io_rw(vdev, test_mem, io, buf, off, =
count,
> > +                                        iswrite, max_width);
> Rethink the patch break up.  It is very hard to follow the way you have i=
t here. I
> think too much effort has been made to break it into steps and it just re=
sults in
> churn.  Maybe a series that does:
>=20
> 1) Introduce the range list, but assume for now only one element, pull th=
at out
> for the inner code - fail if more than one.
> 2) Jump directly to the end goal of list handling - so that's all the fun=
ctional
>    changes currently spread over various patches.
>=20

I replied for this comment on patch 5.

>=20
> Why is this path needed?  If nothing in the list we still hit the final
>=20
>         if (pos < end) {
>                 ret =3D __vfio_pci_do_io_rw(vdev, test_mem, io, buf + pos=
 - off,
>                                           pos, end - pos, iswrite, max_wi=
dth);
>                 if (ret < 0)
>                         return ret;
>         }
>=20
> which does the same as this.

Yes, it is same for an empty list but VGA and nvgrace-gpu pass NULL instead=
 of a
list. list_for_each_entry() would dereference it. I can drop the
early return and put the loop under NULL check for excluded.

Thanks,
Manish
>=20
>=20
>=20
>=20
> > +
> > +     list_for_each_entry(x, excluded, entry) {
> > +             if (!(x->flags & flag) || x->range.end < pos)
> > +                     continue;
> > +             if (x->range.start >=3D end)
> > +                     break;
> > +
> > +             if (pos < x->range.start) {
> > +                     len =3D x->range.start - pos;
> > +                     ret =3D __vfio_pci_do_io_rw(vdev, test_mem, io,
> > +                                               buf + pos - off, pos, l=
en,
> > +                                               iswrite, max_width);
> >                       if (ret < 0)
> >                               return ret;
> >                       pos +=3D len;
> >               }
> >
> > -             len =3D min(end, excluded->end + 1) - pos;
> > +             len =3D min(end, x->range.end + 1) - pos;
> >               if (!iswrite) {
> > -                     u8 val =3D 0xFF;
> > -                     size_t i;
> > -
> > -                     for (i =3D 0; i < len; i++)
> > -                             if (copy_to_user(buf + pos - off + i, &va=
l, 1))
> > -                                     return -EFAULT;
> > +                     ret =3D vfio_pci_fill_reads(buf + pos - off, len)=
;
> > +                     if (ret)
> > +                             return ret;
> >               }
> >               pos +=3D len;
> >       }
> > @@ -227,7 +248,10 @@ ssize_t vfio_pci_bar_rw(struct
> vfio_pci_core_device *vdev, char __user *buf,
> >       struct pci_dev *pdev =3D vdev->pdev;
> >       loff_t pos =3D *ppos & VFIO_PCI_OFFSET_MASK;
> >       int bar =3D VFIO_PCI_OFFSET_TO_INDEX(*ppos);
> > -     struct range x, *excluded =3D NULL;
> > +     struct vfio_pci_excluded_range x =3D {
> > +             .flags =3D VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE=
,
> > +     };
> > +     LIST_HEAD(excluded);
> >       resource_size_t end;
> >       void __iomem *io;
> >       struct resource *res =3D &vdev->pdev->resource[bar]; @@ -263,8
> > +287,8 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, ch=
ar
> __user *buf,
> >               if (!io)
> >                       return -ENOMEM;
> >               if (rom_start < end) {
> > -                     x =3D DEFINE_RANGE(rom_start, end - 1);
> > -                     excluded =3D &x;
> > +                     x.range =3D DEFINE_RANGE(rom_start, end - 1);
> > +                     list_add(&x.entry, &excluded);
> >               }
> >
> >               /*
> > @@ -285,13 +309,14 @@ ssize_t vfio_pci_bar_rw(struct
> vfio_pci_core_device *vdev, char __user *buf,
> >       }
> >
> >       if (bar =3D=3D vdev->msix_bar) {
> > -             x =3D DEFINE_RANGE(vdev->msix_offset,
> > -                              vdev->msix_offset + vdev->msix_size - 1)=
;
> > -             excluded =3D &x;
> > +             x.range =3D DEFINE_RANGE(vdev->msix_offset,
> > +                                    vdev->msix_offset + vdev->msix_siz=
e - 1);
> > +             if (list_empty(&excluded))
> > +                     list_add(&x.entry, &excluded);
> >       }
> >
> >       done =3D vfio_pci_core_do_io_rw(vdev, res->flags & IORESOURCE_MEM=
, io,
> buf, pos,
> > -                                   count, excluded, iswrite, max_width=
);
> > +                                   count, &excluded, iswrite,
> > + max_width);
> >
> >       if (done >=3D 0)
> >               *ppos +=3D done;
> > diff --git a/include/linux/vfio_pci_core.h
> > b/include/linux/vfio_pci_core.h index d311534b185d..c13d3e5ef6b1
> > 100644
> > --- a/include/linux/vfio_pci_core.h
> > +++ b/include/linux/vfio_pci_core.h
> > @@ -154,6 +154,15 @@ struct vfio_pci_core_device {
> >       struct list_head        dmabufs;
> >  };
> >
> > +#define VFIO_PCI_EXCLUDE_READ        BIT(0)
> > +#define VFIO_PCI_EXCLUDE_WRITE       BIT(1)
> > +
> > +struct vfio_pci_excluded_range {
> > +     struct list_head        entry;
> > +     struct range            range;
> > +     u32                     flags;
> > +};
> > +
> >  enum vfio_pci_io_width {
> >       VFIO_PCI_IO_WIDTH_1 =3D 1,
> >       VFIO_PCI_IO_WIDTH_2 =3D 2,
> > @@ -198,7 +207,7 @@ void vfio_pci_core_finish_enable(struct
> > vfio_pci_core_device *vdev);  ssize_t vfio_pci_core_do_io_rw(struct
> vfio_pci_core_device *vdev, bool test_mem,
> >                              void __iomem *io, char __user *buf,
> >                              loff_t off, size_t count,
> > -                            const struct range *excluded, bool iswrite=
,
> > +                            struct list_head *excluded, bool iswrite,
> >                              enum vfio_pci_io_width max_width);  bool
> > __vfio_pci_memory_enabled(struct vfio_pci_core_device *vdev);  bool
> > vfio_pci_core_range_intersect_range(loff_t buf_start, size_t buf_cnt,

