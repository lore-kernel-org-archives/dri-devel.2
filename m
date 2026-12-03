Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0FF6606A332
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cdgVIbNv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 312FA10E3D6;
	Thu,  3 Dec 2026 04:51:34 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010058.outbound.protection.outlook.com [52.101.46.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4787610E3D6
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 04:51:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u3hS5wojM9VL5oZ6nW5LzisV7/DiljsGtHzg83OqCee8AaNW81N3yyFolZsvMvpj4R0k7crFQQjZmbaLkp25RBeXZD0dPpxFeJ5q+6tOtHyDoLMJ1taiXjyNWk+tVh+XGSAR7ST6tVFQQplUUoPXqjG76L2aoivIr2RnBECEJuab1UV/7McSOJyxD4hsu3VoUydQZFqJ8Wv6p8cTwAq8b1bw6QKEEbBfojEfk6zXRY0OKBFUHAnXr4UHe2z4aDh+6568z5s+oShukAFhxUVJhCkepX0xvA0Jgu8JWwrWK9zqvDDPzQHqgptNdqNTy+feQpBVuVaKsvCaZfWNOYnvNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZQYtD3Ek28TOxv3WOZHDurnYDeUxjWFY21Qfi/asIIM=;
 b=xvtsxPLI0Vtr0GVM5n3BHaXzrguPINEJrLaTPwSmkOqsfpzrQVsRztUSXnJ1bFWosulNnaQfTAnfTVh01l1pz2e6YJw7MBu3B+b+eVPvfK6Zjrg6rfFOeDg1PheSMy8n7Yc8aC9XmOI+B86T3lAU8r0pvu4zp6+HP828FXwSg2YYzG5NQl29h9MtMcf9VfXnu8AMKUkFcZ4P0i8NWzJjOIsNMSbkDEGgYEX5q1j3Nbf7eGL0A8CHidY7UwWgVsp+tM3jphmPFuW7gxFE9UaSxmXFfY00h4OhZuUQXiOImvZW2Sx/RszrjcFuwppt36nhg4/wnt4/ZPZOlGnQ6n4HfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZQYtD3Ek28TOxv3WOZHDurnYDeUxjWFY21Qfi/asIIM=;
 b=cdgVIbNvmmjRZ4hIXOnY4Wj91b5jbSsgbFyqIyIJzKJSLXkPB2YP9zPNn3qahawCmMuNEyEtDsLKe4gglzmn0ebMGb2otjymcR9Zmu5r+S+bmpiQ1MIkNF4MoI2SYiITDhAlFwnLvIgx1uxSIql7TGbz0ykskQ1m0aeHRSsXP6UILltHv5H1OrYDlSps6zHo6cT4eRMtmsK61Qf5ar7IY37dHlEuulRSHE7rKFRtG2S4mNkHEFrOM9Lwl2Jzh0z9EVhqqFV8fCJQCh9mTLyK94BwCjE9YuUcO+Ceb67AfHcagbSRk5KbcqNUQbybDegAJkH834VV5YCvRfdXLrbGSQ==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by PH7PR12MB6956.namprd12.prod.outlook.com (2603:10b6:510:1b9::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 04:51:23 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 04:51:23 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Alex Williamson <alex@shazbot.org>
CC: "jgg@ziepe.ca" <jgg@ziepe.ca>, Yishai Hadas <yishaih@nvidia.com>,
 "sumit.semwal@linaro.org" <sumit.semwal@linaro.org>, "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>, "virtualization@lists.linux.dev"
 <virtualization@lists.linux.dev>, "linux-media@vger.kernel.org"
 <linux-media@vger.kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "linaro-mm-sig@lists.linaro.org"
 <linaro-mm-sig@lists.linaro.org>, "linux-cxl@vger.kernel.org"
 <linux-cxl@vger.kernel.org>, Manish Honap <mhonap@nvidia.com>
Subject: RE: [PATCH 4/5] vfio/pci: Advertise the mmap areas around excluded
 ranges
Thread-Topic: [PATCH 4/5] vfio/pci: Advertise the mmap areas around excluded
 ranges
Thread-Index: AQHdgkBCX5o49JIoyUmTrxTF2DtxAbdKYpmAgABbpoA=
Date: Thu, 3 Dec 2026 04:51:23 +0000
Message-ID: <IA1PR12MB9030F1AF0D3271580CB08700BD4B2@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261202093250.1683744-1-mhonap@nvidia.com>
 <20261202093250.1683744-5-mhonap@nvidia.com>
 <20261202161917.49291c15@shazbot.org>
In-Reply-To: <20261202161917.49291c15@shazbot.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|PH7PR12MB6956:EE_
x-ms-office365-filtering-correlation-id: 752b3169-338a-4f6d-deee-08df50f914bb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: LFA9ViLHRVkPG1R/1irzHROttJD/ec57PssJsqzxq6H8XshsfvBXhry/yTuzjPJMacLT2UUkwIls4rjJqlAS4p40FKDGDizO8d5wxmZyhILwHr6E14mE/SHAKhGHwws+4Y4h/ea7G3pk3PGqfwXxR5UIz8BZydn81WGy3ncG6p6/Ciaz9pfmYWUeTZ5YPP1CpQUFXOcti+5zYo2vTz/+i3YKmnOtCCFTEJenqHGzB+ITeyotHw/5YW2hakfRIMpcsXy4MxsAqmWZqR5dRuSTGQRt8Z0UK2I2B1lwYAh3sFcwtuvp5m4QTL7uY4TThbnF7MjLOES6AahCQM67OkRg+Q0zXHvwtVfTq72YT+CGaTuIgbfcTkiQocmtXy+CRTS9ozo1acX6mCNI8SBlEOyf3kIFCtwpEruSYEZw+yJPvUnkFrxDrxndWs/RRKYksYUXw9rbZ4gT9BGKrZQFoag5lPT/2vV24NX0KskPYSFTiKrfa2l/xMv+jxx6f1mw3gyNEDzuojzmqNe+4DKaG4NQL2Uhr0878AgqgJoGBFsfbAXWSrxbXn22KOtPqrqg9gEgzNQTBh5rxrDI6JrAYFM4qodcsl+duvEJvT5rbeYgZ6hq+iBMjEoZzl6F69w4s1deEOJn4D5+Bwm5zfoW2yWXiQD1qoJdNUf6/czB3YN/pZNDox+qd0BXFFAML5kPFYvvcTWRS3lwuvT9P1K+dlCKHCcuQunUwiPrs/rrJVl9bGs=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB9030.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?rEmjib9qjwh1wEysxIFL5qQvqrLmH9StBdPkc1HvVKwBEUPjUEiwBT6vmDjG?=
 =?us-ascii?Q?9/GzkNdE11p92YxPM389REcC+ssRhnhsFM4t9ONlNjUm10VK9e1QNcaILjCl?=
 =?us-ascii?Q?9liK0erB9cT820DdqOYuhPHanfavsL4OPkAlaZ01jYgGTl1YY1g10d6xi5Hj?=
 =?us-ascii?Q?ZmOaCiuCD70QgLGWe3qWeL4+SMh//5pMj9Urux9DyPaG0Kl9CuBJsdraI01Y?=
 =?us-ascii?Q?ZGRqBkbUHR8IemnzlXc18wRm1Tluriy7BdsJzi4uq2bdmlg+YFPWvm7aPGIj?=
 =?us-ascii?Q?gDg2Q2FATeB8v/6wXXARIEPbnpaZr7xGzlyMjs+3SvvIcLOVrt1zQUheMeu3?=
 =?us-ascii?Q?Y9NEzfA8jIUAFUsr65iPUCwycxv2T5m0W3mbZ0XypWaIlddLbDMYeFhK5sDJ?=
 =?us-ascii?Q?2SUqQpEJUqLhAdaGcWMbq68dsLC3nQHc3hss0rU8etQMfsQwHXnwAktK08Wa?=
 =?us-ascii?Q?6cNpMJErXQGdBgGLNQnKEgYivDPPDlVqUTPlzKyCBoIv7hjeKuN2pLMjKClp?=
 =?us-ascii?Q?wn+TPXVvQIQMArTAg72s5znxo3IBYG5cyeBpeHYKfwCZI97ON1880ha4LRyU?=
 =?us-ascii?Q?DFXRAx6+lcJ57WXaAat4YTNBzFZWaJNd/RUobzhykhFUxNhBaWQvpguE9qXB?=
 =?us-ascii?Q?l9jXp4kPUCm6pHK+FUMkhMTvZlgg2entHEv8KHqg140ahsHNVb1LQI+NxahD?=
 =?us-ascii?Q?Lms6gtUBHtoRViwg3eSaDo/WN5V57oJG9MbT5GlZQZplT1FdYFrOHm9cLsED?=
 =?us-ascii?Q?76yfda3WLeIDvAWPFrzAZQZJDEqyPBq3B6XwrX2jdGgqZExXKfeTy2CS7rON?=
 =?us-ascii?Q?V+9pXGbh/jWp8Tciaun9fViPkegn82cIMxH4V73u+/e+S8lIK1UIn1sZPQAn?=
 =?us-ascii?Q?QywZCDDTQKl2J59RmpEPdFCgZMMSxg7X0pzVefG8oPY9YqDa3u5hPefn4E3M?=
 =?us-ascii?Q?XWT/UG1sc6ssTnJXjNmA6iUbfMkoirefA5UP9ph9ItUqMlQ8CYGYPVQl5QiK?=
 =?us-ascii?Q?98mLcYqHWj1WnvCnbr29kK8MxvvlbcgSfYULqigqHb28MPgIGRmTfOM8gJVC?=
 =?us-ascii?Q?z7X7LGCis6XdpPrH8qKMNaWq4JEbW1nX0C1yNt2Ow7OaCZDJ/Y629mRzLfe6?=
 =?us-ascii?Q?zQqTU49sTpR5iVR2BQR3omZLrcpN4NAJa0VnZT1iehXEJJDR6BMq3YVucMRe?=
 =?us-ascii?Q?mjbLsT8WYMcIwzt/JInQgeozylp1hh7tnkoFgtM9ibJeKvzDJbEiK+Z8Gj3e?=
 =?us-ascii?Q?0bzkWq5l079y4rTIS+KZJ52pU3He2s6Q4lejFB73/4dIF65MWPdI+GU/Djyk?=
 =?us-ascii?Q?Kin0bUlr58FOuVp1vgjK5joiwKy0gDcRkUbtOwqqOVz5F5gXiiQKXqC04k31?=
 =?us-ascii?Q?f8L76UYXae2w5ubaguyaxsFecm2cPYA57UIv9E6J8Y0aBdI45Tu33Y7SsnUF?=
 =?us-ascii?Q?5gN/mZ/f9blVB9OLLqZCPfjdy+wf+U4b8tFArfmdKH7dl0VRbY2Qw4/o2IN9?=
 =?us-ascii?Q?4WScvFq7WEc7/22O5pYYHHcvdp3XIgVuHhmKpH6qJV5RgP2pGXd/iggIqAXe?=
 =?us-ascii?Q?zhlQEunV4kfzI6QKzkKWjlcg/hwR9wBcY1VE7lwzpwDCFcfNorcAfVkNxt8w?=
 =?us-ascii?Q?DErsCV+6CYUvoqTRRxRoMEVs4nwvgKOygR9aqM7KPh82TF4DmgGO3LvkYALj?=
 =?us-ascii?Q?cDyEEabrJ+lcZjzVV8wyKwtwskmkV9cB0VgR6IYPi4Fqp1Ft?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9030.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 752b3169-338a-4f6d-deee-08df50f914bb
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 04:51:23.4397 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: x+JvuGotahhBCLa/XJvjk84eHKl2Svn8ds5eJLncjwRrLeZt6na2rCdFgOrpwQunmOALo9X97HgVB8LPhERFHg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6956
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Alex Williamson <alex@shazbot.org>
> Sent: Thursday, December 3, 2026 4:49 AM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: jgg@ziepe.ca; Yishai Hadas <yishaih@nvidia.com>;
> sumit.semwal@linaro.org; kvm@vger.kernel.org; virtualization@lists.linux.=
dev;
> linux-media@vger.kernel.org; dri-devel@lists.freedesktop.org; linaro-mm-
> sig@lists.linaro.org; linux-cxl@vger.kernel.org; alex@shazbot.org
> Subject: Re: [PATCH 4/5] vfio/pci: Advertise the mmap areas around exclud=
ed
> ranges
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Wed, 2 Dec 2026 15:02:49 +0530
> <mhonap@nvidia.com> wrote:
>=20
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > A range excluded from mmap must not be reachable through an mmap of
> > its BAR. Refuse an mmap that overlaps such a range, and advertise the
> > BAR with a sparse mmap capability that lists the areas between the
> > excluded ranges, so a VMM maps those and traps the rest.
> >
> > Commit a32295c612c5 ("vfio-pci: Allow mapping MSIX BAR") removed such
> > a hole around the MSI-X table, because with pages larger than 4KB it
> > also hid the registers next to the table. The hole comes back only for
> > ranges excluded from mmap. VFIO_REGION_INFO_CAP_MSIX_MAPPABLE is
> not
> > reported when such a range covers the pages of the MSI-X table.
> >
> > A BAR without mmap-excluded range does not get new capability. The
> > MSI-X table is excluded from read and write only, so the MSI-X BAR is
> > unchanged.
>=20
> Why are we rehashing MSI-X here?
>=20
> This should really go in with a series that actually defines an mmap excl=
usion,
> otherwise it's dead code.  We also shouldn't preemptive define
> VFIO_PCI_EXCLUDE_MMAP in the previous patch without the support here.
> Thanks,
>=20

Okay, I will drop the change msix_mmapable_cap()
In v2, I will only define _READ/_WRITE. _MMAP will move to vfio-cxl v7 seri=
es
in the patch before HDM decoder register become the first range excluded fr=
om
mmap.

Thanks,
Manish

> Alex
>=20
> >
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/vfio_pci_core.c | 72
> > ++++++++++++++++++++++++++++++++
> >  1 file changed, 72 insertions(+)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_core.c
> > b/drivers/vfio/pci/vfio_pci_core.c
> > index ec09d58405fd..0b9da823456e 100644
> > --- a/drivers/vfio/pci/vfio_pci_core.c
> > +++ b/drivers/vfio/pci/vfio_pci_core.c
> > @@ -988,17 +988,81 @@ static int vfio_pci_for_each_slot_or_bus(struct
> pci_dev *pdev,
> >       return walk.ret;
> >  }
> >
> > +static bool vfio_pci_bar_range_excluded(struct vfio_pci_core_device *v=
dev,
> > +                                     int bar, u64 start, u64 len, u32
> > +flags) {
> > +     struct range r =3D DEFINE_RANGE(start, start + len - 1);
> > +     struct vfio_pci_excluded_range *x;
> > +
> > +     list_for_each_entry(x, &vdev->excluded_ranges[bar], entry) {
> > +             if ((x->flags & flags) && range_overlaps(&x->range, &r))
> > +                     return true;
> > +     }
> > +
> > +     return false;
> > +}
> > +
> >  static int msix_mmappable_cap(struct vfio_pci_core_device *vdev,
> >                             struct vfio_info_cap *caps)  {
> > +     u64 start =3D ALIGN_DOWN(vdev->msix_offset, PAGE_SIZE);
> > +     u64 end =3D ALIGN((u64)vdev->msix_offset + vdev->msix_size,
> > + PAGE_SIZE);
> >       struct vfio_info_cap_header header =3D {
> >               .id =3D VFIO_REGION_INFO_CAP_MSIX_MAPPABLE,
> >               .version =3D 1
> >       };
> >
> > +     if (vfio_pci_bar_range_excluded(vdev, vdev->msix_bar, start,
> > +                                     end - start, VFIO_PCI_EXCLUDE_MMA=
P))
> > +             return 0;
> > +
> >       return vfio_info_add_capability(caps, &header, sizeof(header));
> > }
> >
> > +static int vfio_pci_excluded_sparse_cap(struct vfio_pci_core_device *v=
dev,
> > +                                     int bar, struct vfio_info_cap
> > +*caps) {
> > +     u64 bar_len =3D pci_resource_len(vdev->pdev, bar);
> > +     struct vfio_pci_excluded_range *x;
> > +     u32 count =3D 0, i =3D 0;
> > +     u64 pos =3D 0;
> > +
> > +     list_for_each_entry(x, &vdev->excluded_ranges[bar], entry) {
> > +             if (x->flags & VFIO_PCI_EXCLUDE_MMAP)
> > +                     count++;
> > +     }
> > +     if (!count)
> > +             return 0;
> > +
> > +     struct vfio_region_info_cap_sparse_mmap *sparse __free(kfree) =3D
> > +             kzalloc_flex(*sparse, areas, count + 1);
> > +     if (!sparse)
> > +             return -ENOMEM;
> > +
> > +     list_for_each_entry(x, &vdev->excluded_ranges[bar], entry) {
> > +             u64 hole =3D ALIGN_DOWN(x->range.start, PAGE_SIZE);
> > +
> > +             if (!(x->flags & VFIO_PCI_EXCLUDE_MMAP))
> > +                     continue;
> > +             if (hole > pos) {
> > +                     sparse->areas[i].offset =3D pos;
> > +                     sparse->areas[i++].size =3D hole - pos;
> > +             }
> > +             pos =3D max(pos, ALIGN(x->range.end + 1, PAGE_SIZE));
> > +     }
> > +     if (pos < bar_len) {
> > +             sparse->areas[i].offset =3D pos;
> > +             sparse->areas[i++].size =3D bar_len - pos;
> > +     }
> > +
> > +     sparse->header.id =3D VFIO_REGION_INFO_CAP_SPARSE_MMAP;
> > +     sparse->header.version =3D 1;
> > +     sparse->nr_areas =3D i;
> > +
> > +     return vfio_info_add_capability(caps, &sparse->header,
> > +                                     struct_size(sparse, areas, i));
> > +}
> > +
> >  int vfio_pci_core_register_dev_region(struct vfio_pci_core_device *vde=
v,
> >                                     unsigned int type, unsigned int sub=
type,
> >                                     const struct vfio_pci_regops *ops,
> > @@ -1147,6 +1211,10 @@ int vfio_pci_ioctl_get_region_info(struct
> vfio_device *core_vdev,
> >                               if (ret)
> >                                       return ret;
> >                       }
> > +                     ret =3D vfio_pci_excluded_sparse_cap(vdev, info->=
index,
> > +                                                        caps);
> > +                     if (ret)
> > +                             return ret;
> >               }
> >
> >               break;
> > @@ -1840,6 +1908,10 @@ int vfio_pci_core_mmap(struct vfio_device
> *core_vdev, struct vm_area_struct *vma
> >       if (req_start + req_len > phys_len)
> >               return -EINVAL;
> >
> > +     if (vfio_pci_bar_range_excluded(vdev, index, req_start, req_len,
> > +                                     VFIO_PCI_EXCLUDE_MMAP))
> > +             return -EINVAL;
> > +
> >       /*
> >        * Ensure the BAR resource region is reserved for use.
> >        */
>=20

