Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D81606A685
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XEEUtEB+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0541510E43B;
	Fri, 11 Dec 2026 09:56:25 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010013.outbound.protection.outlook.com
 [40.93.198.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4F5E10E43B
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:56:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ihGSNXl5ZdsEl1k2bCeYuT4ckAnTV6mKjpdIepS+tPgSJ0bwnBElS6tTwjPzgKv6ddmorxJYI8jHoT4P5o0APb2UK+v0f6wQOs45qSDNoBglaQu/OsmhyHcnNYR9yttDkqbwtHYDx/KHJ6ofhZxvCRRcJaHpzHP0qj7UvReIGOvS8DbUuCxzcR7xP+UwkssHdzTSkCYT+/Axak/eDE4M1zS992YY5wtmOeWuy0NjzHZ1ASuf7DGk26y/Dg9U1jI4QZJBtY2uJN/EYV3y7Vl/XXj+WsxulKLOz+pLi7hCszYSJjUX6TsMtYuXQu40EXOcIpyhBDh6euAaSUfq8eY8sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CPhDAimxc1FfuySQB31jndqjf+mKFgJ/9lZpKrUfSMQ=;
 b=j9vgg560KFAtkRK0D0j08MoN4X0MeUbL8eJDkweFP97tv+0FcWYYeFdVNEvl8ptryF81Iovgac6bU30tyZFfoF4Dse5vwLu4XU9S0UFYE9qDuMRm8lZmEpwH+s3xIRNwR/JEYneA0jife4gK1ACUQFMKG1/WqmbqtZzQHAqXTp1UAqh9c4wEPZiEoquUZN6bABNYBtALsGtnv3OKzjJ+KDGphAleQFHLtXHJj4peyx6xJYOcJ9Y5JQZNUdawFT4awlKI4bpp9PHRgOBUuCmGA69Mb5PcrTbt/gxzjaTiuZBdo4DJF4/wDSmRCLucmmDIrmxNd0ISC6FRSJb3q/XKbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CPhDAimxc1FfuySQB31jndqjf+mKFgJ/9lZpKrUfSMQ=;
 b=XEEUtEB+/KCZqKcLMhqcTiFBM0K1yz5mr29ldsejiqp5cVU2ARAt+UMDmLXZLzQe3yBLznjDN1GjeeKqfdpyd2RmrJUZ/0m3dUStUxyH74qMpJAxCz3TQQf4weHRZc56iQshic/cDSMVFzUA3y+xw2ulGjg7+2gfwptSXZc1b/RZ9ypET7oEwn2KqD9zm8fTYUd4hGOFalP1y1S065CbOmrEV0jcPOCf1VlRXg3dWaxyHU64g7WDIE/6jwzcsbA8Pgi5oEjNjuqYXNSFunpXxEiwlpZ1iGQpbq8nNAD1DfOjl0kdauDbg8hgl6T9EL0bwm67OrsrAdpBtSchVn/YYA==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by CY0PR12MB825472.namprd12.prod.outlook.com (2603:10b6:930:130::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 09:56:16 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 09:56:16 +0000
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
Subject: RE: [PATCH v2 8/9] vfio/pci: Add per-BAR excluded ranges and put the
 MSI-X table on them
Thread-Topic: [PATCH v2 8/9] vfio/pci: Add per-BAR excluded ranges and put the
 MSI-X table on them
Thread-Index: AQHdhX7jDSnXCYaR+Uy0yJThh+LFvbdSl9CAgAUHqRA=
Date: Fri, 11 Dec 2026 09:56:15 +0000
Message-ID: <IA1PR12MB9030C612EC091F5C68B3C836BD532@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-9-mhonap@nvidia.com>
 <20261207220303.1bb8b5b6@shazbot.org>
In-Reply-To: <20261207220303.1bb8b5b6@shazbot.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|CY0PR12MB825472:EE_
x-ms-office365-filtering-correlation-id: d198d85d-9056-47fc-909f-08df576cff39
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|56012099006|11063799006|4143699003|6133799003|22082099003|18002099003|261026121527099003|10067099003|261028144727099003|261022105027099003|261022115727099003|261026140227099003|261102123227099003|261021121427099003|261022075727099003|261009223027099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: 0K4buSfgDHO9+fnNvo0jt6NoiD0cB5oltaXPndpY2IJNOy2N8Mk6rFXRKN4r+qaR+7na92m9qb2N/Quj8WCHa/LRLt8Ita/W1aaHsVAyGwUQXh/O0GD7KuB9PbZGib+i2CaeuOtLPk9hAV5+DmjayR7uQvBl8Uz3gpdcwvlFPLqWKFdU3vfpACGgy90aOheJd/0A/DewpXd7iC4JqiO8D75gEtNPrIGRwcSgxNpnKMHqve/0GmYkwpiVxp/mj1JDcj1Ulce02Va8pEwL6n9BcR/NCuAHsuNy3dJmVI1i57DA8v9zFwz7oZrgwy6DBDhYukpuxvmIDo6nKajoIvmwxGwx8RO//XAdLlCprxoKaFNkxfRSG9BipuAisz96F4PUSiaijh+C/RpBf7rxU1QP19ogMy2yRS1yqGOsDS5ywtQxX8WZeXfyaXvTRcxxcDAI+gXwI4DtgtAAM2A9WSCXZ6Mx6PfR/tPPXJFpEXxKHuMXMj+UoYzN/cjVOelt2sJEfmxn3YA7YQF6q5pPSnbKme6qGag/sPblgvs5SwGiNVSghmdyotL3Rs7Xj4KniGgO6pF8DMdCos47YBsB4gfSG8X0Gn986DDPJewOpPKy0CMAs+/u8DqEElXZWtD0z6tgm2pd0Ex9iNIyBlSfGMQkJdjn8SyRpKevlsdkjIyH2sldJPSxlZDwnSt9UvqqsfEp7GsdVExvuQS1A9xBF/i4lDG+t/HJXAEX5cvDY6LzG4s=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB9030.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(261026121527099003)(10067099003)(261028144727099003)(261022105027099003)(261022115727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022075727099003)(261009223027099003)(261021123027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?41B952d/3oW7OsECdl1C5KReX9wjYGKnkAUVMANxxyvkUopVe5bMXuDZ4zRr?=
 =?us-ascii?Q?iJRfNyo1e2yEMKKccgdd/Ln5XiD3//ejGliVnkay3bUqiaUkQGHGoBw02202?=
 =?us-ascii?Q?sDRT15QK9s1zfDa0g7FYyME/BHgUscRkLw7su+UP5rjF34n12oyMegEGPqSW?=
 =?us-ascii?Q?UeT38rdQ6iYrvWwPkgniNGWpC9Q31UzNDwcSw4Jvyw4pikNvg5q3ld+0gZ6u?=
 =?us-ascii?Q?B6JvH0uAKye2X3t0A7iiFDYhQvg8fIR5uleFaJ1ggD+ByIpn6RxlgkF4BlIv?=
 =?us-ascii?Q?Dzp7SHh7+zm3l17KB4ixv9/CVawRqTsDr4mbBm46Uh74bC+xP3Ub/vX1oVWs?=
 =?us-ascii?Q?9uGddzyJ1Q5RS3ATkRWoUhVV6r+dhr9VrEj+FSvkfNpdjjHDhuWZx48ME6HG?=
 =?us-ascii?Q?kEcbPDBY9SwzbJh2tRQd600wu6sJtMthz+mnoLFPa9nHNqHd4inu6KiewJzI?=
 =?us-ascii?Q?HcAusC4B3IIdOHJzYLYgrUkSSNYyc5sjrK02vzlnBfYBJhNcOCgquilcNd40?=
 =?us-ascii?Q?ZjnMoLAkyY9YfcdR1yhCSQvuMehk/9jkBKGz7MxC+EiXKcbeuVczc9JKTis1?=
 =?us-ascii?Q?YhiePb5zZiJHrbe80f0ru+0tYsqAKg00tOekzXfsNn1L7LXkiirt6gzG9dUQ?=
 =?us-ascii?Q?BRwORL8u5MKK3YgraxkI1neueZKGf4wHyjemvehU9WF9Rl9ubF+J2G7XQrEl?=
 =?us-ascii?Q?8p3yannAnUSsvGojpa2u0XTjnzAxF0xQff5kxuTyQVbJQbrWT0gK7oWoD84o?=
 =?us-ascii?Q?Tm/rUzOfxEn1XhoiD0hPbuuNaVI3iGCz4RcqzMLlyK7qbiodLhTrM1VMtZl1?=
 =?us-ascii?Q?8Ny/dGBDPitM24pC6Vvru5mRu0p377Vb2t7BN/BZGWlWd/UY4s3C1Jivdq48?=
 =?us-ascii?Q?fy/sM+FBVwESo/pJg5RML03mR+Ru4mTJkiiwWHEiKd66rpBWBeHhyYjKx7OO?=
 =?us-ascii?Q?+v6tYn1iMLvSilV3nT8TuimZia3VhNQSHOvK+LCys+Cmw/7XLmpYOoTDESP7?=
 =?us-ascii?Q?m0eekz9sXq9Vt8Lb3OXYLoK4/1T2/JCrqW9CArs8ffVn/kutIrff697/faIf?=
 =?us-ascii?Q?zme50fVUv+wDeurcy/E+uZz5Y8RyDN3FfpzX4DxZQpuQ638XB9IfZVODQ+b2?=
 =?us-ascii?Q?m9aT06pbE4oVq33Vk+DQ1cC3ilNFuWUG630T1BDoOjSTBdmRE3aj3sc7CaVx?=
 =?us-ascii?Q?8K0VAG4nMZZbs+v4t08QN9SDIHv/LVcG6RF7SmuBxBB1B3Ic36dYjJ7JBXu5?=
 =?us-ascii?Q?aaI3sZSOKIwLi0rKKrP/IiQ1GJueE+QjOYTdWldtwUAlQpOf5FItMb7VjkwP?=
 =?us-ascii?Q?ICzRwiPJGgyFucUwCz016rwOhydf1ofEO9LrvuUNRUSmU9pevcX+7aMxm/6e?=
 =?us-ascii?Q?wryaHRBaXwgK0rmDu4rhdc7IvdiEiuD4q8la2MfSXrrAkd0wm5Jg4mArmxln?=
 =?us-ascii?Q?N7HrgHsA6id8zHjW9gsu0sD6GPAGT1lAjRwWsc1waQQ/ft2x1FwGaS5gvvtq?=
 =?us-ascii?Q?6tQUnL5eXcW4Ky5Ttp/OJKh9leZTtrE7vryji114slwqdWEoQMib2oaBer9a?=
 =?us-ascii?Q?9H9vT+GVtwCwbOuxszaWzIW2KwZgT50Ph7r+i18jYquONN97BZkiDZISUFhv?=
 =?us-ascii?Q?ScWSm1zhDSaYB8b4eS8q/lBzEqC9ecmGAXisQahkIOv+hreKsDrSvpgAthrG?=
 =?us-ascii?Q?fRefP0XA4Sylvff2TUgD+wFKv02LWeKsAZU+0IuDR7weu91W?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9030.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d198d85d-9056-47fc-909f-08df576cff39
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 09:56:15.5812 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BYwJrFtDwYEna4sqxNW/9UrynrfaiSgMcc50BGiWxxSlg2eXmahig9En1AnPKx5gr/LYhygceA4lwf3ZcNlV7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY0PR12MB825472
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
> From: Alex Williamson <alex@shazbot.org>
> Sent: Tuesday, December 8, 2026 10:33 AM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: jgg@ziepe.ca; Yishai Hadas <yishaih@nvidia.com>;
> sumit.semwal@linaro.org; kvm@vger.kernel.org;
> virtualization@lists.linux.dev; linux-media@vger.kernel.org; dri-
> devel@lists.freedesktop.org; linaro-mm-sig@lists.linaro.org; linux-
> cxl@vger.kernel.org; alex@shazbot.org
> Subject: Re: [PATCH v2 8/9] vfio/pci: Add per-BAR excluded ranges and put
> the MSI-X table on them
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Sun, 6 Dec 2026 18:08:42 +0530
> <mhonap@nvidia.com> wrote:
>=20
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > vfio-cxl will add the HDM decoder registers of a CXL device as a
> > second excluded range of a BAR.
> >
> > Keep a sorted list of excluded ranges for each standard BAR, built in
> > vfio_pci_core_init_dev() and freed in vfio_pci_core_release_dev(). The
> > lists do not change while the device is registered, so readers take no
> > lock; a range added after registration gets -EBUSY and a warning. An
> > empty or overlapping range, or one past the end of the BAR, gets
> > -EINVAL.
> >
> > Decode the MSI-X table location once, in vfio_pci_core_init_dev(),
> > instead of at each open, and put the table on the list of its BAR,
> > clipped to the BAR. A config read error fails the init with -EIO. A
> > table whose BIR or offset is outside the standard BARs gets a warning
> > and no range. The ROM BAR keeps its list on the stack.
>=20
> Say why the ROM BAR keeps its list on the stack.

Okay, for v3, I will add that excluded range starts at the end of ROM image=
 and
excluded ranges array only covers the standard BARs.

>=20
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/vfio_pci_core.c | 136
> > +++++++++++++++++++++++++++----  drivers/vfio/pci/vfio_pci_rdwr.c |
> 16 ++--
> >  include/linux/vfio_pci_core.h    |   2 +
> >  3 files changed, 127 insertions(+), 27 deletions(-)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_core.c
> > b/drivers/vfio/pci/vfio_pci_core.c
> > index 92887de0c83c..84d178d72bcf 100644
> > --- a/drivers/vfio/pci/vfio_pci_core.c
> > +++ b/drivers/vfio/pci/vfio_pci_core.c
> > @@ -580,7 +580,6 @@ int vfio_pci_core_enable(struct
> vfio_pci_core_device *vdev)
> >       struct pci_dev *pdev =3D vdev->pdev;
> >       int ret;
> >       u16 cmd;
> > -     u8 msix_pos;
> >
> >       if (!vdev->disable_idle_d3) {
> >               ret =3D pm_runtime_resume_and_get(&pdev->dev);
> > @@ -629,22 +628,7 @@ int vfio_pci_core_enable(struct
> vfio_pci_core_device *vdev)
> >       if (ret)
> >               goto out_free_zdev;
> >
> > -     msix_pos =3D pdev->msix_cap;
> > -     if (msix_pos) {
> > -             u16 flags;
> > -             u32 table;
> > -
> > -             pci_read_config_word(pdev, msix_pos + PCI_MSIX_FLAGS, &fl=
ags);
> > -             pci_read_config_dword(pdev, msix_pos + PCI_MSIX_TABLE, &t=
able);
> > -
> > -             vdev->msix_bar =3D table & PCI_MSIX_TABLE_BIR;
> > -             vdev->msix_offset =3D table & PCI_MSIX_TABLE_OFFSET;
> > -             vdev->msix_size =3D ((flags & PCI_MSIX_FLAGS_QSIZE) + 1) =
* 16;
> > -             vdev->has_dyn_msix =3D pci_msix_can_alloc_dyn(pdev);
> > -     } else {
> > -             vdev->msix_bar =3D 0xFF;
> > -             vdev->has_dyn_msix =3D false;
> > -     }
> > +     vdev->has_dyn_msix =3D pdev->msix_cap &&
> > + pci_msix_can_alloc_dyn(pdev);
> >
> >       if (!vfio_vga_disabled(vdev) && vfio_pci_is_vga(pdev))
> >               vdev->has_vga =3D true;
> > @@ -2165,6 +2149,117 @@ static void vfio_pci_vga_uninit(struct
> vfio_pci_core_device *vdev)
> >                                             VGA_RSRC_LEGACY_MEM);  }
> >
> > +/**
> > + * vfio_pci_core_add_excluded_range() - Exclude a BAR sub-range from
> > +read and write
> > + * @vdev: vfio PCI device
> > + * @bar: BAR index, below PCI_STD_NUM_BARS
> > + * @start: offset of the range in @bar
> > + * @size: length of the range in bytes
> > + * @flags: VFIO_PCI_EXCLUDE_* accesses the range is excluded from
> > + *
> > + * Ranges on one BAR do not overlap and lie inside the BAR.
>=20
> "Ranges on the BAR do not overlap and are contained within the BAR."?

Okay, I will update this.

>=20
> > + *
> > + * Return: 0, -EINVAL for an invalid or overlapping range, -EBUSY
> > +once the
> > + * device is registered with vfio, or -ENOMEM.
> > + */
> > +static int vfio_pci_core_add_excluded_range(struct vfio_pci_core_devic=
e
> *vdev,
> > +                                         int bar, u64 start, u64 size,
> > +                                         u32 flags) {
> > +     const u32 valid =3D VFIO_PCI_EXCLUDE_READ |
> VFIO_PCI_EXCLUDE_WRITE;
> > +     struct vfio_pci_excluded_range *x, *pos;
> > +     struct range r, bar_range;
> > +     u64 bar_len, end;
> > +
> > +     if (WARN_ON_ONCE(refcount_read(&vdev->vdev.refcount)))
> > +             return -EBUSY;
>=20
> Sashiko notes this is reaching into the vfio core device private data.
> It's a bit unusual to guard static functions from this degree of misuse, =
but
> there are already the try_get and put registration helpers that act on th=
is exact
> field.  If a try_get succeeds here, we could put and return error.
>=20

Okay, I will verify with try_get_registration call at this point as suggest=
ed.

> > +
> > +     if (bar < 0 || bar >=3D PCI_STD_NUM_BARS || !flags || (flags &
> > + ~valid))
>=20
> int bar is passed from a u8.  If it stayed a u8 we wouldn't need the <0 t=
est.

Ack.

>=20
> > +             return -EINVAL;
> > +
> > +     bar_len =3D pci_resource_len(vdev->pdev, bar);
> > +     if (!bar_len)
> > +             return -EINVAL;
> > +
> > +     bar_range =3D DEFINE_RANGE(0, bar_len - 1);
> > +
> > +     if (!size || check_add_overflow(start, size - 1, &end))
> > +             return -EINVAL;
> > +     r =3D DEFINE_RANGE(start, end);
> > +
> > +     if (!range_contains(&bar_range, &r))
> > +             return -EINVAL;
> > +
> > +     list_for_each_entry(pos, &vdev->excluded_ranges[bar], entry) {
> > +             if (range_overlaps(&pos->range, &r))
> > +                     return -EINVAL;
> > +             if (pos->range.start > start)
> > +                     break;
> > +     }
> > +
> > +     x =3D kmalloc_obj(*x);
> > +     if (!x)
> > +             return -ENOMEM;
> > +
> > +     x->range =3D r;
> > +     x->flags =3D flags;
> > +     list_add_tail(&x->entry, &pos->entry);
> > +
> > +     return 0;
> > +}
> > +
> > +static void vfio_pci_free_excluded_ranges(struct vfio_pci_core_device
> > +*vdev) {
> > +     struct vfio_pci_excluded_range *x, *tmp;
> > +
> > +     for (int bar =3D 0; bar < PCI_STD_NUM_BARS; bar++) {
> > +             list_for_each_entry_safe(x, tmp, &vdev->excluded_ranges[b=
ar],
> > +                                      entry) {
> > +                     list_del(&x->entry);
> > +                     kfree(x);
> > +             }
> > +     }
> > +}
> > +
> > +static int vfio_pci_exclude_msix_table(struct vfio_pci_core_device
> > +*vdev) {
> > +     struct pci_dev *pdev =3D vdev->pdev;
> > +     u64 offset, size, bar_len;
> > +     u32 table;
> > +     u16 flags;
> > +     u8 bir;
> > +
> > +     vdev->msix_bar =3D 0xFF;
> > +     if (!pdev->msix_cap)
> > +             return 0;
> > +
> > +     if (pci_read_config_word(pdev, pdev->msix_cap + PCI_MSIX_FLAGS,
> &flags) ||
> > +         pci_read_config_dword(pdev, pdev->msix_cap + PCI_MSIX_TABLE,
> &table) ||
> > +         PCI_POSSIBLE_ERROR(flags) || PCI_POSSIBLE_ERROR(table))
> > +             return -EIO;
> > +
> > +     bir =3D table & PCI_MSIX_TABLE_BIR;
> > +     offset =3D table & PCI_MSIX_TABLE_OFFSET;
> > +     size =3D ((flags & PCI_MSIX_FLAGS_QSIZE) + 1) * 16;
> > +     vdev->msix_bar =3D bir;
> > +     vdev->msix_offset =3D offset;
> > +     vdev->msix_size =3D size;
> > +
> > +     if (bir >=3D PCI_STD_NUM_BARS ||
> > +         offset >=3D pci_resource_len(pdev, bir)) {
> > +             pci_warn(pdev, "Invalid MSI-X table location (BIR %u, off=
set
> %#llx)\n",
> > +                      bir, offset);
> > +             return 0;
> > +     }
> > +
> > +     bar_len =3D pci_resource_len(pdev, bir);
> > +     size =3D min(size, bar_len - offset);
>=20
> I think this is here to keep the MSI-X excluded range within the BAR sinc=
e the
> old solution would not have caused a device init failure if the MSI-X tab=
le
> overhangs the BAR.  It deserves a comment.  Thanks,
>=20

Okay, I will add a comment at this point.

Thanks,
Manish

> Alex
>=20
> > +
> > +     return vfio_pci_core_add_excluded_range(vdev, bir, offset, size,
> > +                                             VFIO_PCI_EXCLUDE_READ |
> > +                                             VFIO_PCI_EXCLUDE_WRITE);
> > +}
> > +
> >  int vfio_pci_core_init_dev(struct vfio_device *core_vdev)  {
> >       struct vfio_pci_core_device *vdev =3D @@ -2185,6 +2280,12 @@ int
> > vfio_pci_core_init_dev(struct vfio_device *core_vdev)
> >       INIT_LIST_HEAD(&vdev->dmabufs);
> >       init_rwsem(&vdev->memory_lock);
> >       xa_init(&vdev->ctx);
> > +     for (int bar =3D 0; bar < PCI_STD_NUM_BARS; bar++)
> > +             INIT_LIST_HEAD(&vdev->excluded_ranges[bar]);
> > +
> > +     ret =3D vfio_pci_exclude_msix_table(vdev);
> > +     if (ret)
> > +             goto err_destroy;
> >
> >       return 0;
> >
> > @@ -2200,6 +2301,7 @@ void vfio_pci_core_release_dev(struct
> vfio_device *core_vdev)
> >       struct vfio_pci_core_device *vdev =3D
> >               container_of(core_vdev, struct vfio_pci_core_device,
> > vdev);
> >
> > +     vfio_pci_free_excluded_ranges(vdev);
> >       mutex_destroy(&vdev->igate);
> >       mutex_destroy(&vdev->ioeventfds_lock);
> >       kfree(vdev->region);
> > diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c
> > b/drivers/vfio/pci/vfio_pci_rdwr.c
> > index 66616dfbe63e..f4654b565da8 100644
> > --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> > +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> > @@ -251,7 +251,8 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device
> *vdev, char __user *buf,
> >       struct vfio_pci_excluded_range x =3D {
> >               .flags =3D VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE=
,
> >       };
> > -     LIST_HEAD(excluded);
> > +     LIST_HEAD(rom_excluded);
> > +     struct list_head *excluded;
> >       resource_size_t end;
> >       void __iomem *io;
> >       struct resource *res =3D &vdev->pdev->resource[bar]; @@ -288,7
> > +289,7 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, ch=
ar
> __user *buf,
> >                       return -ENOMEM;
> >               if (rom_start < end) {
> >                       x.range =3D DEFINE_RANGE(rom_start, end - 1);
> > -                     list_add(&x.entry, &excluded);
> > +                     list_add(&x.entry, &rom_excluded);
> >               }
> >
> >               /*
> > @@ -300,23 +301,18 @@ ssize_t vfio_pci_bar_rw(struct
> vfio_pci_core_device *vdev, char __user *buf,
> >                * worked reliably for years before qword access is enabl=
ed.
> >                */
> >               max_width =3D VFIO_PCI_IO_WIDTH_4;
> > +             excluded =3D &rom_excluded;
> >       } else {
> >               io =3D vfio_pci_core_get_iomap(vdev, bar);
> >               if (IS_ERR(io)) {
> >                       done =3D PTR_ERR(io);
> >                       goto out;
> >               }
> > -     }
> > -
> > -     if (bar =3D=3D vdev->msix_bar) {
> > -             x.range =3D DEFINE_RANGE(vdev->msix_offset,
> > -                                    vdev->msix_offset + vdev->msix_siz=
e - 1);
> > -             if (list_empty(&excluded))
> > -                     list_add(&x.entry, &excluded);
> > +             excluded =3D &vdev->excluded_ranges[bar];
> >       }
> >
> >       done =3D vfio_pci_core_do_io_rw(vdev, res->flags & IORESOURCE_MEM=
,
> io, buf, pos,
> > -                                   count, &excluded, iswrite, max_widt=
h);
> > +                                   count, excluded, iswrite,
> > + max_width);
> >
> >       if (done >=3D 0)
> >               *ppos +=3D done;
> > diff --git a/include/linux/vfio_pci_core.h
> > b/include/linux/vfio_pci_core.h index c13d3e5ef6b1..d8e6dd6c6a2c
> > 100644
> > --- a/include/linux/vfio_pci_core.h
> > +++ b/include/linux/vfio_pci_core.h
> > @@ -152,6 +152,8 @@ struct vfio_pci_core_device {
> >       struct notifier_block   nb;
> >       struct rw_semaphore     memory_lock;
> >       struct list_head        dmabufs;
> > +     /* Set before registration and freed at release: readers take no =
lock */
> > +     struct list_head        excluded_ranges[PCI_STD_NUM_BARS];
> >  };
> >
> >  #define VFIO_PCI_EXCLUDE_READ        BIT(0)

