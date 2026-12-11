Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088F9606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lmI3YD5o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AA6311328E;
	Fri, 11 Dec 2026 09:30:35 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012065.outbound.protection.outlook.com
 [40.107.200.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D9B011328E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:30:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NIdKYp07U1g4Sf70SLWloVffQMWwVZ4n/O5K1hMrMZuEiONQS7ygxlqsiT5xLnXfjrNPo4CPg64Ey5eEcbIHTlPXFGnqhjyBc13jrxe41KnQKLrdSTJmPBwd9z/+/xAjBhmBO04bxrj+N6JeWUgRs6Vdi9LJZstK/lCX6yorNq3TpFu2zo3IFX3CNLPyKUN1u8o6nmW4Yn5ChNIdlQ9x/WM0PDKvZMW2Wqg3O790P1QqOqGjNPdkN268CQlrWOrgWfIxUMPPollHp8Dq0jI0C4ncrh5Gm439DDn05x5IC10Bz3aNTXbZeT+yx1nkT1eyec5rs7GwCt3ukB8vv+Dzww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lAcaHaoxkYIDCsRDhNEvd6luWjl+lvN/ZGvmdgdxNic=;
 b=K3eF+5CTdMTjYoKhYJoT4aFji3pcEIXtJ46xrWk3KXKps98sesAM5cAbnhvdaS9H01tz5UyzHdZ8ZQjBUo08PMPB5zgyrtpfTiMK8inxy9XYnWQIfG0UN3Nc1ZdFDsZtt1pkq8wSYgZN+gFWfOinB7zrxNB9nMMOp5UNQ9HSyDrGp+87u8x93SDvAjRSF+Wun/Ky739FwVsL+Am8HONUb+Y1t37H5knd6GL72duwvehulF8CcuwyZWw6ScqUDqsuisBsslDhWwbYfFr2LMFNwZ93usqWm42B8Z6u64RYwdoUuFCnQPlFb4XOPoL1Va6XR7gsv+bye1wfzmantuvl3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lAcaHaoxkYIDCsRDhNEvd6luWjl+lvN/ZGvmdgdxNic=;
 b=lmI3YD5obUiq2AcaL55cjDdtrohI4rXVF0aBE+KyGiJMolc4HVwqJLwNqLeWZLybp0Q8Yfc8LjE7+O092tWppUUqJMVRakWwWIX1lKb4jCCX+/vZgXhPqydwLh06dk04BQh8TwahJDvm4roJPiy1wgzukS3ncZTZV1hqYMZX1RiHeA5KlETpqUMCrKXOzQdiSMJxwLccm+l38YArecs+402m37ddPuGTdWyEnKRmZGL9WCnLvPVI5YAY5uCy6btAo4r8PoqWdmfe5JV53dK12VW15etSSffTdaLaTOzoJ+pwumRVf7GbG/o4R7GH3kl/XDGNWnI9gRsCHsVpC1j4FA==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by BN7PPFDE2ACDA69.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6e6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 09:30:25 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 09:30:24 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Jonathan Cameron <jic23@kernel.org>, Yishai Hadas <yishaih@nvidia.com>
CC: "jgg@ziepe.ca" <jgg@ziepe.ca>, "sumit.semwal@linaro.org"
 <sumit.semwal@linaro.org>, Alex Williamson <alex@shazbot.org>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "virtualization@lists.linux.dev"
 <virtualization@lists.linux.dev>, "linux-media@vger.kernel.org"
 <linux-media@vger.kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "linaro-mm-sig@lists.linaro.org"
 <linaro-mm-sig@lists.linaro.org>, "linux-cxl@vger.kernel.org"
 <linux-cxl@vger.kernel.org>, Manish Honap <mhonap@nvidia.com>
Subject: RE: [PATCH v2 1/9] vfio/virtio: Release vfio-pci-core state when
 legacy I/O setup fails
Thread-Topic: [PATCH v2 1/9] vfio/virtio: Release vfio-pci-core state when
 legacy I/O setup fails
Thread-Index: AQHdhX7UvJnhDLzxAkaVHqsv04W23bdSzZ0AgAC7cACABAbVgA==
Date: Fri, 11 Dec 2026 09:30:24 +0000
Message-ID: <IA1PR12MB903027C4EBFA21DD5C168A4BBD532@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-2-mhonap@nvidia.com>
 <6955ea0e-fe3a-4618-bc1c-679f7bac03a0@nvidia.com>
 <20261208192628.3057e8d0@jic23-hlaptop>
In-Reply-To: <20261208192628.3057e8d0@jic23-hlaptop>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|BN7PPFDE2ACDA69:EE_
x-ms-office365-filtering-correlation-id: dd9b6cfc-a2d7-4663-8071-08df576962a6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|366016|1800799024|23010399003|11063799006|4143699003|5023799004|56012099006|22082099003|18002099003|38070700021|261022105027099003|10067099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003;
x-microsoft-antispam-message-info: dKxDDJsn0pQQZAdDOTTLm50ANkkRgbI9ou3p6rp/ZNo07gdivid/yZ22OvBcOIToM3dRPsND+9zPa/djh1buLjHiClTW6J7Br1qNTJMFy5GjvIOOKKMg3EOW9PwJdfdgjBTWXv2B90yy8FlcbwFTMwWK+f0iLDe+Qzaa9md1hzRTTCuk49TWvapJRd6PDM5jS6+meMSnQtnHv7SbxUk5f1gBcAwWYEADCxmWK61IkqGJAqL0765nlJvcnb2B+LJaCKqoaWLCijm09PzrGKpXf1SAIrwFjG1OKx/HPv/m/RBO0/AmbkziGhedgjT5czVlTr5HRpTHXp8tSF/rSEbC6ovbdI6aWrY3/IpQ1dnE2lqiakF2RYKYhlE6lKWejRpHcXm+p9tuTmqWDLmQ7NfGc7OcsYcL5PX3K/PrcVjxelhCSJznkxhNovkgfjQLxCTS2g8B5dHSP948J8QdyVAD/5umtAJGC7n5L7FaHlLNOFxBKBFVWIdKxlkG1fJajJxNCmpTOZ+0E0/jGL8ekeZ9tLf2ooqXlrny3PwHe1MT19vwdIKKXaYwQDiMyzEXLzXLpoNu66FXq3uswB7nmLmRVbDah2SuorkL1sZs3vi1IdhgHmM6Nb9W3M0g/o3DXgF/vIVu3rzD0lJ0lKGT12Ldg013XpZGhgSd1sDs3nz0s6IJ50G/gdNI6+okjxbu9xYUcm940dEPzmTQWw3OLJ320XkdhjIHfdwbNslCBvliDfk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB9030.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(5023799004)(56012099006)(22082099003)(18002099003)(38070700021)(261022105027099003)(10067099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?3Jyr4cdKk8+AX+p3SFVkaBVNsfwThcv9Vg1aZrhUFseDDIjStmkamQYH7bY1?=
 =?us-ascii?Q?HWxIJQmTFxo+FkQa155b0LugQ+9VoPJEeGY7p/DYaa0C7c++mEvjHfotF5sZ?=
 =?us-ascii?Q?uBQOj7uyY5XqtYW6cG2FbC1kW+AyRxS8WMuIQ9agJC/sreRUhn6/0bTMBtuy?=
 =?us-ascii?Q?qwf+p+iFwp/kcx/H/1rgqQzfxU0vXU09xkHJV4dBP5GQdqBbTjg4jzYe4U2/?=
 =?us-ascii?Q?Jo1m2YFUwRjegscS7YVoWpQaFwe2pgJnl7+IRWXStLDlS84AIvYjCN9kMMke?=
 =?us-ascii?Q?8DnaPwgrGSKgFq89ZIBXFn5GXkbl3Svs/l5vGIv6//vDj7+a/lBblhWhQk1h?=
 =?us-ascii?Q?jRRTat79tEfxQFFdX4zWdNpWtZ7tNwRpmKYudSCM2WYYB/Ma97zbmEXDPvvt?=
 =?us-ascii?Q?6r+CPIjSpdYHPJAzvjXML4EMO4MRAhK2BII1G1lQHsuLAiux3nqch3GsXYDD?=
 =?us-ascii?Q?FRGG2GOZKTVEa2v6zFRYVqoJvsylghGDOUpZwYjMnUIgFLMXh0Oe8M3PAdQv?=
 =?us-ascii?Q?0M0ivNMSjy1mTn6GzjP02lbQSu4LJNckLspalzYrb8q73/uuY1yPDsCzdiuv?=
 =?us-ascii?Q?Ly4hB0pqqR00QoH5KHFaQXr2aLT676/3CmC/2oqZxcN5SDZGfpXEuh4nQujM?=
 =?us-ascii?Q?19NV66+GxvJHiOfRHwEKBAwTMyuvVCO9ijVBoi1DMrvtTzSt4rH7ufmEu8jF?=
 =?us-ascii?Q?NbOfyH4DBmdBGIZHtccKrEJH5oRDSoSk84t2w/yicebPfKdeK2PM1Cl6a6er?=
 =?us-ascii?Q?VpbLHUK4qn2T3dg5wv2mYwytyENkADXRfr/tfR+mdEwcQe0xthauZ0HinrGY?=
 =?us-ascii?Q?FoOIggBjdrSoa8AT7/NymnlIIw0TbB3imPwv66itUPYS1qjwQR+xDJJIPrSV?=
 =?us-ascii?Q?++toPGAMzo5Jg/zGtty1cHIoQ50yWLgymedziNyPmsaHd3omIWuf7wlF/e6l?=
 =?us-ascii?Q?shp4Y31WOPaDsEmYFEi8g4vnjWSoiSUDZ2rYCsu02ziVTTEo2HLRdzi01ofA?=
 =?us-ascii?Q?TrbV78ggKq4gQBl2hiwiEVWquotW84s5mvRdRNVYJAmkiWX8dia4PZDT/sg+?=
 =?us-ascii?Q?s8bHo0cPOfssZ4TnUas2mbxfKnhUVHY71PuGZbLOgK4m1TD06cyLa+CW4hRT?=
 =?us-ascii?Q?gg/KkTtxWGNhXxkSfBpg3OMQm/FM4m0VK764Jv7e8wsCx3bNAfix3sQo/cST?=
 =?us-ascii?Q?YbwajxO2qJ1wmbTV85LPFT92dn6tFaModbYnImeMvGRdcE9eBFz5+GgzKeTn?=
 =?us-ascii?Q?XY+wct2L63Ort5qKPEbmXL4CA0LKefegxx5bTs/bDzgpIaOhLHGAWATRLa+z?=
 =?us-ascii?Q?IORwg2CE43Tth/q/DLQWjjJ5bmHSSf9QjedLJQeeOC7laTKjEqrp/cT3R4e1?=
 =?us-ascii?Q?d96R+AFtSJ6MRHVSijcY1FvgDx/KGR+3wpIa6F9Zb9sXl1KYZidDzUiJeUK6?=
 =?us-ascii?Q?sqCldUtV20GH/aUismUVyRMr7cweuxFnYQNqNiIvFThwn70GQ92cupBxuUbA?=
 =?us-ascii?Q?pP4K4iiehuiGSJJLjmklrEoyDCXgUGqKlMLEdk2xezxAIWiUP+/CEIxk/W8C?=
 =?us-ascii?Q?i7bWiY4pLuQ82jveXAU7K3QK+D5JMbzdJlcGmolwWK6FUVgToMWxPHN2ByHu?=
 =?us-ascii?Q?SQr0KiPiiJ7kfqeI6SM6/cwQUAeZX2Kn5BXeZRP7h/1IHFUQ+ljguXNvH4R+?=
 =?us-ascii?Q?1OqbvDk1MiZfcVoVwTB5pODawUULSoqPPo6QdmjkqXbWdbD/?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9030.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd9b6cfc-a2d7-4663-8071-08df576962a6
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 09:30:24.7453 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: D+OX2uJpAKE8OpRaOtLhEOzQCyOp7MtVLprNUhOh5TjG2xA2hGPgbuUsc8B62epiBAZgqP184Sc3hVxLPvuqQQ==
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
> Sent: Wednesday, December 9, 2026 12:56 AM
> To: Yishai Hadas <yishaih@nvidia.com>
> Cc: Manish Honap <mhonap@nvidia.com>; jgg@ziepe.ca;
> sumit.semwal@linaro.org; Alex Williamson <alex@shazbot.org>;
> kvm@vger.kernel.org; virtualization@lists.linux.dev; linux-
> media@vger.kernel.org; dri-devel@lists.freedesktop.org; linaro-mm-
> sig@lists.linaro.org; linux-cxl@vger.kernel.org
> Subject: Re: [PATCH v2 1/9] vfio/virtio: Release vfio-pci-core state when=
 legacy
> I/O setup fails
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Tue, 8 Dec 2026 10:15:36 +0200
> Yishai Hadas <yishaih@nvidia.com> wrote:
>=20
> > On 06/12/2026 14:38, mhonap@nvidia.com wrote:
> > > From: Manish Honap <mhonap@nvidia.com>
> > >
> > > virtiovf_pci_init_device() returns the error of
> > > virtiovf_init_legacy_io() without undoing vfio_pci_core_init_dev(),
> > > and
> > > vfio_init_device() does not call .release when .init fails, so the
> > > mutexes vfio_pci_core_init_dev() initialized are never destroyed.
> > >
> >
> > Skipping mutex_destroy() here has no real effect, as the device is
> > freed right after .init fails. vfio_pci_core_init_dev() itself doesn't
> > destroy its mutexes on error either. So this is more of a cleanup, and
> > we can consider dropping the Fixes tag.
> >
> > Reviewed-by: Yishai Hadas <yishaih@nvidia.com>
> Agree that Fixes tag not really appropriate for mutex_destroy() but good =
to call
> this anyway as maybe it'll do more than destroy the mutex in the future. =
If
> nothing else, saves us checking if there is anything else to clean up.
>=20
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Ack.

> >
> > > Call vfio_pci_core_release_dev() on that error.
> > >
> > > Fixes: eb61eca0e8c3 ("vfio/virtio: Introduce a vfio driver over
> > > virtio devices")
> > > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > > ---
> > >   drivers/vfio/pci/virtio/main.c | 5 ++++-
> > >   1 file changed, 4 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/drivers/vfio/pci/virtio/main.c
> > > b/drivers/vfio/pci/virtio/main.c index 123ff5193812..f1ca774889f8
> > > 100644
> > > --- a/drivers/vfio/pci/virtio/main.c
> > > +++ b/drivers/vfio/pci/virtio/main.c
> > > @@ -69,7 +69,10 @@ static int virtiovf_pci_init_device(struct vfio_de=
vice
> *core_vdev)
> > >      * The vfio_device_ops.init() callback is set to virtiovf_pci_ini=
t_device()
> > >      * only when legacy I/O is supported. Now, let's initialize it.
> > >      */
> > > -   return virtiovf_init_legacy_io(virtvdev);
> > > +   ret =3D virtiovf_init_legacy_io(virtvdev);
> > > +   if (ret)
> > > +           vfio_pci_core_release_dev(core_vdev);
>=20
> I'd put a blank line here just to make it a tiny bit easier to read.
>=20

Okay, I will add this.

Thanks,
Manish

> > > +   return ret;
> > >   }
> > >   #endif
> > >
> >

