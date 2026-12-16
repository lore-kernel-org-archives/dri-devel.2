Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F8C606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hBHlv7il
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C081210E8E4;
	Wed, 16 Dec 2026 03:16:49 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010031.outbound.protection.outlook.com [52.101.56.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6EC1E10E907
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 03:16:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=etTMsYMZIc0EXij+bPGOhMKmGL4sn93zLVNSZpvLvfSk7Jdf7CXUFueUG9hELWP4ZtHoUxrxUTesTmfaFaUCmIfLka6TC/Fdb398ainyJHUDuw+xKTuwzIqFp5pMNaDNC4zNNt5bBRGAa7o02tjBFWHXFAu070LDBvo4VvuNzPddUKqiW8j2bQzRBRjF8W3jtbfSlGJ3SOo4Z3e2LH65qPfM4wnrsxSGdRFHGKX6mSi2wKpuOE1xZtdwCVTZp53q+LlS6v4mykp3a5alO1WhUSRFnlFF8aFnK6Gga7isA+Nhf7mD87+ObF3XxRbBwJJJi/m/OsNLb0JvRlYlwKZXGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5WPyf4Z9hlI6XsLyjRtruzi7fcBgj5EJexS5ymn2lDc=;
 b=c/hHhSCg7j5ZRg9g3EaSHEbopJrDqLDvQbaatO1o249f+Nu31qcl/RV5gDMZLn71RAJ9ZZX0V9U98bM+chF6/SXyyp+bFJj633lbB+WQpXnN8tH1asri3SAiGOG8MArgjdrfdTPFdut/4hpW6IF7R347jk49aZM9faCQqB2uOpDBt07+TjCvoFCO6HL5WRjc+iF5VQxNhCHIVipUodM9jqzWYlHBKj7LCdKZ3cTPA6kupiaRejrwKVNjIdr2B48sUxcsOPH2fGuFAtiFbcniCcYIDEmKFW8SYWkuSrYfwvp3XYzA3AV3x81u9+jNOYZE5TN3zm9UYJ09UQJqY/oksg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5WPyf4Z9hlI6XsLyjRtruzi7fcBgj5EJexS5ymn2lDc=;
 b=hBHlv7ilrL6tYxwVgEiNS+haAQy1ELyrNW5iE2sUnaboMhSaDcEyKEceznUET0oT9a+Ssh+toWgCmbR09BC0vn6w5pqhkc5/L5CdxpYcSDwo/fwcieEcOdtAIrZDLM+Uo43c5rRMudsd8wuKNRm2A+2fBjeonQSJTzQyRvDrihBiErLniaallHbcJvZ7Akel7YTJ4PX59xivxqtCRwK/vo7ESRdK0Wqxto5hcxqvxTN9y9+H2rd6g+uprLeHBofgW7zUfZj6IgTbp88qHE85JmHWocjWSg6IRVgi8WmMyxjM2zC0kX/UfK9YW8T/0u64Lhuhtv+X9nrXeHZ4gZD7hQ==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by BL1PR12MB5996.namprd12.prod.outlook.com (2603:10b6:208:39c::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 03:16:37 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 03:16:37 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Alex Williamson <alex@shazbot.org>
CC: "jgg@ziepe.ca" <jgg@ziepe.ca>, Yishai Hadas <yishaih@nvidia.com>,
 "piotr.piorkowski@intel.com" <piotr.piorkowski@intel.com>,
 "sumit.semwal@linaro.org" <sumit.semwal@linaro.org>, "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>, "virtualization@lists.linux.dev"
 <virtualization@lists.linux.dev>, "linux-media@vger.kernel.org"
 <linux-media@vger.kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "linaro-mm-sig@lists.linaro.org"
 <linaro-mm-sig@lists.linaro.org>, "linux-cxl@vger.kernel.org"
 <linux-cxl@vger.kernel.org>, "jonathan.cameron@oss.qualcomm.com"
 <jonathan.cameron@oss.qualcomm.com>, Richard Cheng <icheng@nvidia.com>,
 Manish Honap <mhonap@nvidia.com>
Subject: RE: [PATCH v3 7/9] vfio/pci: Take a list of excluded ranges in
 vfio_pci_core_do_io_rw()
Thread-Topic: [PATCH v3 7/9] vfio/pci: Take a list of excluded ranges in
 vfio_pci_core_do_io_rw()
Thread-Index: AQHdizO+85adkCBT1kKu9iV99E47IrdevU+AgABDrYA=
Date: Wed, 16 Dec 2026 03:16:37 +0000
Message-ID: <IA1PR12MB9030FF846F62FB66B4F60D93BD5E2@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261213185557.4160807-1-mhonap@nvidia.com>
 <20261213185557.4160807-8-mhonap@nvidia.com>
 <20261215161313.007b7a64@shazbot.org>
In-Reply-To: <20261215161313.007b7a64@shazbot.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|BL1PR12MB5996:EE_
x-ms-office365-filtering-correlation-id: f08a54e9-3336-440c-3d16-08df5b22fee1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|7416014|376014|23010399003|11063799006|4143699003|261021123027099003|261022105027099003|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|38070700021|10067099003;
x-microsoft-antispam-message-info: QE6isu0jUsP2A2aEO0O5ZvgAscSf+m/UnHMuNwH1JeSNGBuacTc7khsKn9H8HjB5lj40DVrV9kPhALRjN4V86z8f57HhcCM4+3Rd+cR/ysoCk/QMIcZTOzo1y2UmHwEuIWcRuLxuqIR2irMczF6uaBVbCLg8o2NcDd6JiBe2bP7+Wahv3HBVI361uH3k2svBSLJHf1ri6cyLsg5hqkb7mQ7GjCt7I4PXfejpav7Fu2A9o52wYw5jMqUaLX1WgklrsPmG6kofKTOcyfm1qI10F3oY3AJ5FiD5cy81CuO7d3zXrgAxkKMf28REzo6+x2ArSqVhW4gfQXaKFCf70eRQutNPQzNl6ME0uboQoPbmOqCkq8AucQkggcvz0m1Im7e4Df259qzlq5MyGcSnqLHXxswgizBoTRc9JtlQgGH9TbJ/zMpTNLzy6JOobtWgjnvZIuuz/XQCKkVuWCIr4O5zE+i61tlB1M/m4dR6oeync7Rb/Kw6H0BvfJUOWuUh25j3QXcL3I35XNgP5MC6KHjRVnWjrnP9csPlsWnDFsuLOhz5vNtmDeAyQatnOZ9i1tYqXAYw71SjZh04HU5pPDMmqHmzH+Fh0mHG6k9TihtPNjzLm4FSqyFnS5cVicTMdw0H/AotHULKbdNq7JseRDelysn05uQWErXKfo5W/yY9cU3iHNTXBPE+RQDzJDK/mvMZkGn06NSKGJAolv2y/7+GQejQPZq/aoXQwsMAHP9fkUc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB9030.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(11063799006)(4143699003)(261021123027099003)(261022105027099003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(38070700021)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?91Pgp5TbxtHqBmDH1XKK9CAvGYxbJlSuOL0a9UOupjByaMVaPafuXzAPdgA1?=
 =?us-ascii?Q?e/Y3ZUgMXzWG9e4N9Slz/t82hjyLNBa2Y9CjOAGBjZc7svkc+uGO4/C/7wT4?=
 =?us-ascii?Q?KMp1uJ2iTcYY7Fmb/3IsO7vDU9QqTxN82K/5eft5egRWndzPC/xo5NwWa1g7?=
 =?us-ascii?Q?VRo3qwewDET2TZDgcqafMP8K+W22usdlKg5vwDBYCg10sioMuf2JL54cz/NG?=
 =?us-ascii?Q?9aAIJsreN0HVjL4Oa88VYq47yt9JII+oWHQSFnV24BVszXKQ/TKBJ2u4JI4e?=
 =?us-ascii?Q?6tVPQFc/5iiUBbp4awsFsSK8Ynd5WrF7g1s4m4XJQA9B7+UZ5VlhcOOp6Hbz?=
 =?us-ascii?Q?83xQkHqPYS+YSShG8GEEwSYFptkP9ZQsaUMjisSQk2e+mieQyIyAwAkmEMjC?=
 =?us-ascii?Q?KIxt8bmvats25eVUt30QFyA4jWTIF5QulU0o3GfsgBoTYko69y7WCsGBUThM?=
 =?us-ascii?Q?yR8zS0XWRp9w+ZR7eOavLf7wk91mgySFZC+Ey1QI8X19TDGGtQcgkAUub3Ol?=
 =?us-ascii?Q?7/KbNc+F5f+vb4v1Tq0wz3atCfEEDtq3HJtX48wRfKnkgOoaOggwlQj1zrdN?=
 =?us-ascii?Q?ZoYbQf72Pcb/mk7ALa61jRlQRV1TGPpPwVqrN01ZNTQ3JP8/aahxCCvCovWa?=
 =?us-ascii?Q?AcTZoHfwL7U+wpLCpJciEtP81LqVMjFqGW1T/BW+ix8n6qz9bbhiPnYirbWP?=
 =?us-ascii?Q?orIfTxiXvdP11WZeXdhnUxiDcJLaWYEx4Fhr7N0vHtY0OAe79VozohsKo45b?=
 =?us-ascii?Q?yxE8y1vXF6dt0weKtkjvXRSux1OQV/cXoNrRir45w5vFi8d8nr26Jb8giHbS?=
 =?us-ascii?Q?t8JmdH52WqpmU2hzJdmNpwfLnaPl7gJh9rTQdHgBgD792Htc006nU5lVc3QY?=
 =?us-ascii?Q?Jjm6Kp80nJxWeoNIhEl32fCoAkxUyn06+cmagj8fFr+H9DTY0zwdeZJ7LQfA?=
 =?us-ascii?Q?BbCqW6xsmvSxOzzHx6kzw4R2yzPZJl7X6+T5YH4U+U6TxbveKcxF640xHKlJ?=
 =?us-ascii?Q?C4CNBDQil1ISV7cC7b74K7DpnWrdrljGfo4qRqxq+EJHebD4vbuaTX3ndhIM?=
 =?us-ascii?Q?+xtHDZrok7qfZOPtQrTJPRBDrK6MXYJJ+Ae04wtqOj/K7lEn+PWslcPmeZqI?=
 =?us-ascii?Q?qBuLl/wHi/UXcXzQw0eFX9tBQhTUtZJNS60p+YtFiXklcuFNixpSkm7SGJIz?=
 =?us-ascii?Q?9ZFkUxzNXbvb1m9G/o/l11rgpkU5EMdYZLXEPeSz2h8OciK4i6ZF0LUHZGrI?=
 =?us-ascii?Q?Pq0LYvy01ki56qUfRzYTWUqECLiZLhG+X0gdiN3LbV6a1oBNDEb5hhNu2WYM?=
 =?us-ascii?Q?lAcliIqJhz9hgh7hlVhL6JMebOVgKy+uAI0BxJkm4nhtA16hME8NcZ0DtYrz?=
 =?us-ascii?Q?DYe6M0g9sBTZ+vRytZu7d+qAX0Y7dc7nbT0Mf369+GjCQlylavgZGn5BJiKd?=
 =?us-ascii?Q?aGiUOJo0jg1Dp5i8VYlRa7vgjhQ1tflWJyQsw4ZpZ8C76rWbNQ7MHm1VzqoA?=
 =?us-ascii?Q?yFdqkPZ7WZ0BhNNdyc8zzLtciq1+RgkLy073dJFlYEzS7ouiHKEk8yiHpuL+?=
 =?us-ascii?Q?5hbSsJZ8r74fyNlNHoXqBJyc5h5kGTN7G1ZKCH8MRE9hz6ajSztsgNPMo3s1?=
 =?us-ascii?Q?rWAEdZjdLCyS6MwirXDVFD3C9AIZwInq+9kMTz3rtMs6NusJvX9g6Ur/RD+b?=
 =?us-ascii?Q?1JsY/fbhN/tWsisqeF36/7FzS9mfqohsIft8bG8VO0QTpgsc?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9030.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f08a54e9-3336-440c-3d16-08df5b22fee1
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 03:16:37.2646 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dY0QAXB1sY/uqz8cefMkac56/KgMBeqTxaUG+R8ncYzkX278FsvB7dwUogc4ekcYWvJx5EvCVYjYafhhQkWXNw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5996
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Alex Williamson <alex@shazbot.org>
> Sent: Wednesday, December 16, 2026 4:43 AM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: jgg@ziepe.ca; Yishai Hadas <yishaih@nvidia.com>;
> piotr.piorkowski@intel.com; sumit.semwal@linaro.org; kvm@vger.kernel.org;
> virtualization@lists.linux.dev; linux-media@vger.kernel.org; dri-
> devel@lists.freedesktop.org; linaro-mm-sig@lists.linaro.org; linux-
> cxl@vger.kernel.org; alex@shazbot.org;
> jonathan.cameron@oss.qualcomm.com; Richard Cheng <icheng@nvidia.com>
> Subject: Re: [PATCH v3 7/9] vfio/pci: Take a list of excluded ranges in
> vfio_pci_core_do_io_rw()
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Mon, 14 Dec 2026 00:25:55 +0530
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
>=20
> Nit, we pushed the MSI-X branch into the non-ROM BAR branch of
> vfio_pci_bar_rw(), which I would agree is not a functional change, but de=
serves
> an acknowledgment in the commit log since it looks otherwise unrelated.
> Maybe something like:
>=20
>   With the single entry list on the stack in vfio_pci_bar_rw() the MSI-X
>   exclusion range is pushed into the non-ROM branch to make it
>   programmatically impossible to corrupt the list.  The MSI-X table is
>   only valid within a non-ROM BAR anyway.
>=20
> I can fold this on when applied, but I do want to give last call for revi=
ew on this
> series if Jonathan or Richard (or others) want to have a last opportunity=
 to find
> issues or toss in their R-b.  Thanks,
>=20
> Alex
>=20
> PS - Please Cc your maintainers and active reviewers when posting.

Sorry, seems like some issue in my posting script. I will make sure to corr=
ectly
CC reviewers and maintainers from next time.

>=20
> >
> > No functional change.
> >
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/vfio_pci_rdwr.c | 85 ++++++++++++++++++++------------
> >  include/linux/vfio_pci_core.h    | 11 ++++-
> >  2 files changed, 64 insertions(+), 32 deletions(-)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c
> > b/drivers/vfio/pci/vfio_pci_rdwr.c
> > index b5d54b818b29..ea014e981d1f 100644
> > --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> > +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> > @@ -172,42 +172,61 @@ static ssize_t __vfio_pci_do_io_rw(struct
> vfio_pci_core_device *vdev,
> >       return done;
> >  }
> >
> > +static int vfio_pci_fill_reads(char __user *buf, size_t len) {
> > +     u8 val =3D 0xFF;
> > +
> > +     for (size_t i =3D 0; i < len; i++)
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
> > -                     if (ret < 0)
> > -                             return ret;
> > +     if (excluded) {
> > +             list_for_each_entry(x, excluded, entry) {
> > +                     if (!(x->flags & flag) || x->range.end < pos)
> > +                             continue;
> > +                     if (x->range.start >=3D end)
> > +                             break;
> > +
> > +                     if (pos < x->range.start) {
> > +                             len =3D x->range.start - pos;
> > +                             ret =3D __vfio_pci_do_io_rw(vdev, test_me=
m, io,
> > +                                                       buf + pos - off=
,
> > +                                                       pos, len, iswri=
te,
> > +                                                       max_width);
> > +                             if (ret < 0)
> > +                                     return ret;
> > +                             pos +=3D len;
> > +                     }
> > +
> > +                     len =3D min(end, x->range.end + 1) - pos;
> > +                     if (!iswrite) {
> > +                             ret =3D vfio_pci_fill_reads(buf + pos - o=
ff, len);
> > +                             if (ret)
> > +                                     return ret;
> > +                     }
> >                       pos +=3D len;
> >               }
> > -
> > -             len =3D min(end, excluded->end + 1) - pos;
> > -             if (!iswrite) {
> > -                     u8 val =3D 0xFF;
> > -                     size_t i;
> > -
> > -                     for (i =3D 0; i < len; i++)
> > -                             if (copy_to_user(buf + pos - off + i, &va=
l, 1))
> > -                                     return -EFAULT;
> > -             }
> > -             pos +=3D len;
> >       }
> >
> >       if (pos < end) {
> > @@ -227,7 +246,10 @@ ssize_t vfio_pci_bar_rw(struct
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
> > +285,8 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, ch=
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
> > @@ -282,16 +304,17 @@ ssize_t vfio_pci_bar_rw(struct
> vfio_pci_core_device *vdev, char __user *buf,
> >                       done =3D PTR_ERR(io);
> >                       goto out;
> >               }
> > -     }
> >
> > -     if (bar =3D=3D vdev->msix_bar) {
> > -             x =3D DEFINE_RANGE(vdev->msix_offset,
> > -                              vdev->msix_offset + vdev->msix_size - 1)=
;
> > -             excluded =3D &x;
> > +             if (bar =3D=3D vdev->msix_bar) {
> > +                     x.range =3D DEFINE_RANGE(vdev->msix_offset,
> > +                                            vdev->msix_offset +
> > +                                            vdev->msix_size - 1);
> > +                     list_add(&x.entry, &excluded);
> > +             }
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

