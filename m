Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4B6606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MHGxVHLr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4219510E3F1;
	Thu,  3 Dec 2026 04:51:40 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010058.outbound.protection.outlook.com [52.101.46.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B68310E3F1
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 04:51:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E6Ba5t8OiN6pItHBbqs4dDG1fVHGDwSs0yovUh5k8kVFYVQzaY7YVfPXIMWTr8w96lpO1vdS/F2EFpkrTRBViEwPXNMMUx10YOlrNgCFO9VaPKvAf3vOBe0xaNLChI6HCGP9lnAt7RYvWMwXPLmjwQX27VDLqScRQNujSwVUD9iM8gs+1y5dHFK0yARHDaCDhZ+dWU2fxPukpRbPsxwlXdQiHk+hvCKobCw17aPbdOQ0SKCZJ9XNAxey1szKEDCahE0iqRfuLBeRrqA+j8MT2ilwKiNjMYStknyNsXIL7IYcOwiMMZkYnBEkU8XEACXk6i4vFDbUkeRTgsgWL6bvJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xPT2CAu5muf4lgdzNFHdpOX79aiXAokcWNMugbSyySU=;
 b=V3pvHliWoEDeXw0YkF5lCHpbY5tN0B7HBfFzhWFNiXxd7E48uDAN//OvT8S74o1dl5JRpStyi28O4TdtTFCM8c4GMFuH2hsRJEfqfzqBSkIFNL5YHVURQre2FOTTtCV1LykFoEQdmVy+Nct7vmH2FQNjWSqn594/89+3n5Twq4fLMCFLALdS763/Vj44RBhXAnhkwbDoGGaSfmJA07KctWlELhr0JSLtDNWdG6tEqHH8gM06iofy9jcC/xRf//fuK3sm43G2tOVv3oY7gz2cE0QWy1mFuC6HZCNPqGLv1dyfbyc72iWgoP/AY6dSFZEcyq8PM9Gyz+zHj440mKONpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xPT2CAu5muf4lgdzNFHdpOX79aiXAokcWNMugbSyySU=;
 b=MHGxVHLrZqPONowxVuvF5t3bszOOImUSU/gy+ccauActaSwtuDsP39Wnb/sQqaGqc1XfAzNMBRtFKAJ+qPNgih/kMl2CeD1lERaaj0fePK/INEcVu2+WrqA3WE6rm7LebV7d7KY8/0+/6EsXZnkTLC3ZSEYKWCnz1Vs6t0ik6xTUeb0Lhn8VksvBAzkiyEsfsh7WM57NbyqrNar2ZKWS6FEotYLITzw0uSvhs0OLvRESehCMkjC8x0rApSwHdDsaQSvmDjj3vIFZI5tBeHyB+yhgofsx3WFSAFva6luDYJwKrYVVqeqoXD4U6nsJ2tnwaZadvemumm+8Q0kxf7VG8w==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by PH7PR12MB6956.namprd12.prod.outlook.com (2603:10b6:510:1b9::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 04:51:27 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 04:51:27 +0000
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
Subject: RE: [PATCH 5/5] vfio/pci: Refuse ioeventfds and dma-buf exports over
 excluded ranges
Thread-Topic: [PATCH 5/5] vfio/pci: Refuse ioeventfds and dma-buf exports over
 excluded ranges
Thread-Index: AQHdgkBGs/TLUBBZ8Eicm2OMT2NyG7dKYpKAgABcTOA=
Date: Thu, 3 Dec 2026 04:51:27 +0000
Message-ID: <IA1PR12MB90307DE990B7B7A6DCC3869FBD4B2@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261202093250.1683744-1-mhonap@nvidia.com>
 <20261202093250.1683744-6-mhonap@nvidia.com>
 <20261202161911.1fc80ac4@shazbot.org>
In-Reply-To: <20261202161911.1fc80ac4@shazbot.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|PH7PR12MB6956:EE_
x-ms-office365-filtering-correlation-id: c88ea823-718d-4835-6814-08df50f91723
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|261021123027099003|261102130727099003|261026121527099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: IezO3cx3nRWKEo/G5hql06sIqGJHOSJVDxetdvI7ovBO8SnvvJTbGvlJ+Z76jXJuugI2n5vxUmC8bha6cQEniv1Z4GVTDMOq7VVyry/SZdVbCSNlyryz29/tim751A2+Ln6d+sxwEQRw1f6vA4nKh9Gk+Ycbnj2Ajn8GGbaSqZ9zNJ/Ow86JWHGT0hb3AQKgEsrjRUXlyufF3MYcf7o1JL4ozM6twug04mQOtmymr6vmSwW/2o9ZkdfcKxJLXmSemid0xRYNpOT3TVpx93NfSbXQnwzdF+VHea7deLBIAEzesfDya65gixQXgNbhh5zKYdbElgpKW6p+zqK6I1cCoHZ/DcrwOfyGTF6JbC4lj7irmb5jRZvUDeGofg7yNbv187x+jV596a/0WLK8hMEfF1a+zkhNDgi0yr+7IwNz3DMPleyBjPCxnaaKAFxFe8g3Vfu/PU5L4r9fnu/loxbWsLwbo7f3O+KCjK7+2XGffWaFbg4CWKNMqSnlwodViFsVsTcwU7F9mc0Wtw6N+p94H6cm50GBik5Em7biDb/SnCvOsyfuVrZKKiLaDXT8mb051dyWWd02p3ADkxdOjGQiSpuzhAl/KMGZbEri8GJFurWtcwSdzgL2oCFBnJlSqaBIXR0ZU2cermua2YreQMZ/rJrY94BM2zu0RrqzwF5fqNwfpVA6xBZBfT46yqS2pfeD/EubpOnGS67R7IXrmVxLW6xQqxSaeTYfUMhrEdsQYUw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB9030.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261021123027099003)(261102130727099003)(261026121527099003)(261026140227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?eFZBknqk0U69q/8sNMGgyvpyxss2jxCqYJvzurdFmulde3ZBdxj4Y63cCEt0?=
 =?us-ascii?Q?8tkSTwxpzEL35RAG77F7LAifK+1LeKUKpTiiZGW3qX2SbpHcEdup4OXPHsOb?=
 =?us-ascii?Q?GYAB5j9Ndi4BwqBqzEzHt/UbDJX9+lo2UCZBmHPcjaqSNI21uVYSHI9G8uoE?=
 =?us-ascii?Q?jeoTne//9khWiUx8m2qApIgt0fO5Z5vpUsRjbLYEi8ECjbGz5azNuT6h472I?=
 =?us-ascii?Q?8SyTVcpqjAUVG9cOdICYHGkj7Xy7mtP4BNrdPTxkIXBEYzEULTSinMaXWP6x?=
 =?us-ascii?Q?qAXhpFB8LZfzVbR1BrgQCFF3gSZ1Gh9dCEznGALfdn8MtgrJjd62jBKe69Jz?=
 =?us-ascii?Q?qMWzS4Ga6kijLKwjy/EgiDA5vIm62ACIwm2W5t1klVXCsZl3GfknhTBuOv9z?=
 =?us-ascii?Q?VBQTlsPMdsJAAL/n/myMTbjcBrKT0aDpTC5vPapnWnCIX6RopPcmtaFVB0V2?=
 =?us-ascii?Q?1f0RwmXdGqjr+dC0LBdekQmo4bbBB+iy2yOWjVkA+ja59osoHI+LJ7NAhFaq?=
 =?us-ascii?Q?tetXs1bMYAk9g0HOT9R0nhiWXgXTWx0Ab3IIRUY8mqDJNM2psJWOkQ/qouy4?=
 =?us-ascii?Q?9ym8E3Uz3MopBXbGIF156dvFYUeMdlpzBL8DEgCEWhxCH/2A8G1E2yJ0wY10?=
 =?us-ascii?Q?aD/6/tBjZ2CHKcql300bpTIrocCxClilcrfKbwklaUmlEt19DP5z4+wf3a+N?=
 =?us-ascii?Q?uxRz2lBJD85rlX2kghOzOvqTNHLPc9NYOuB9Plujnh4Qqh2OSH+FL64cB34N?=
 =?us-ascii?Q?CoVj94Uz9ycifhgagVQcF+kNoptN8gquvCKBo20mAZNcRmyiQmjVveYVJBAW?=
 =?us-ascii?Q?EqLhPAOxDdtWqrag6J2jbLiRYPgK70oDAxvaT+DNh8Fnk07/cibgLFlC+Rfm?=
 =?us-ascii?Q?vMtm7GvuUr8FYWPCcj514l2Sa6qJdrxpDnUXp0lEENwCjsuQpRGuxj85zQZO?=
 =?us-ascii?Q?EupsugQV9fgF/dHvfYM+rm8zcTvMUW2jFlFJOMpsKqbM20VOhNIQqNtsgiSO?=
 =?us-ascii?Q?OI2mJ8OwhDqe3NZg5hcPmHI3/1SAKbpDYuko0R43EHVLDRJVU25t94BA1ObI?=
 =?us-ascii?Q?k2Kp7MzQeQHVOI/htvPhUvtgBVaFqyzQpxpT7AdPcI35YYgfMA10hB6f49fe?=
 =?us-ascii?Q?OHAa83XByQ9Z2M0ohL8SkXWNV/HY0KxH+mNXoXIsjcxENKKi9AYOuqLdi1J0?=
 =?us-ascii?Q?Cn+mqKtJDWHzGrJwoU6p2KKoKBPGvWbMDxVAynF6OGtq7IoPVeGwBEP8ekRE?=
 =?us-ascii?Q?5BGWcpaKRYik5dODWHvnXeYnd6JhllZD+VKMAiTTkeetb1EPsNsNzpfAdwVd?=
 =?us-ascii?Q?do8yjNbiPGrJYyW0VsrGcmTN4Xogybk6gblU40KoaEEKIL/SZHT9yIwBS3iR?=
 =?us-ascii?Q?9eEFSBfxlWrhDj1fXzACFzXsLV8vB3ZAQj004fApVPl+SHUOWYJJtb9EogWn?=
 =?us-ascii?Q?qXHeUKFopUer+SQa2MUEg2O79J7KbBFZrk/NwkMwM+JmkD4E82TWhCVilFo8?=
 =?us-ascii?Q?cDLXAq04aLdDbnwCIfTyoBwiyNe1OQwzkRjzbUq1Oad9lA69lrG2SXsL4/GM?=
 =?us-ascii?Q?AJjsQYlQieUkGZVI6sBE74Mgjjx9bDEv49MxVp+vn7AwioEQEK4JXfxajOfe?=
 =?us-ascii?Q?UvIRwGr3paUUUj1tSiyELkKIq3EoLbKRx9sef4AvePuJU2IZ3EbgDxfhgfkc?=
 =?us-ascii?Q?/6vqRbkOtwg0dLZ5++aczbpsqxZtiOHvZIAk3iYcE9brJJXN?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9030.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c88ea823-718d-4835-6814-08df50f91723
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 04:51:27.4534 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SG6wJ+au2Crlc/Db1rVbW25wosqZ/63+4OJkFfrO0aV88qC4kuuzkbx+LRFBr6vqJGaUTmVL0zOxdd51tz6GJw==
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
> sumit.semwal@linaro.org; kvm@vger.kernel.org;
> virtualization@lists.linux.dev; linux-media@vger.kernel.org; dri-
> devel@lists.freedesktop.org; linaro-mm-sig@lists.linaro.org; linux-
> cxl@vger.kernel.org; alex@shazbot.org
> Subject: Re: [PATCH 5/5] vfio/pci: Refuse ioeventfds and dma-buf exports
> over excluded ranges
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Wed, 2 Dec 2026 15:02:50 +0530
> <mhonap@nvidia.com> wrote:
>=20
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > vfio_pci_bar_rw() keeps the excluded ranges of a BAR off the device,
> > but two other paths can reach BAR MMIO without it.
> >
> > An ioeventfd writes the BAR directly when it fires, through
> > vfio_pci_core_iowriteN(). Refuse an ioeventfd whose range overlaps a
> > write-excluded range. This replaces the open-coded MSI-X test: the
> > MSI-X table is a write-excluded range, and the BAR length test already
> > refuses the part of a table past the BAR.
> >
> > A dma-buf export of a BAR range lets an importer map it for DMA, which
> > reaches a range that the BAR keeps off mmap. Refuse an export whose
> > ranges overlap an mmap-excluded range in validate_dmabuf_input(), so
> > the dma-buf follows the same rule as mmap.
>=20
> These are different things they fall into different categories.  An ioeve=
ntfd is
> just a write triggered by an eventfd.  The WRITE exclusion series is inco=
mplete
> without it.  MSI-X shouldn't be left open coded relative to ioeventfds.
>=20
> dma-buf export is a memory access through DMA.  It's more related to mmap=
.
> It should be implemented along with VFIO_PCI_EXCLUDE_MMAP.
> Thanks,
>=20

Agreed; In v2, I will keep the ioeventfd check as last patch of this series=
.
dma-buf check will be moved to vfio-cxl series which introduces the=20
EXCLUDE_MMAP flag/mmap check.

Thanks,
Manish

> Alex
>=20
> >
> > Suggested-by: Alex Williamson <alex@shazbot.org>
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/vfio_pci_core.c   |  4 ++--
> >  drivers/vfio/pci/vfio_pci_dmabuf.c | 10 ++++++++--
> >  drivers/vfio/pci/vfio_pci_priv.h   |  3 +++
> >  drivers/vfio/pci/vfio_pci_rdwr.c   |  6 ++----
> >  4 files changed, 15 insertions(+), 8 deletions(-)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_core.c
> > b/drivers/vfio/pci/vfio_pci_core.c
> > index 0b9da823456e..5d54d624982f 100644
> > --- a/drivers/vfio/pci/vfio_pci_core.c
> > +++ b/drivers/vfio/pci/vfio_pci_core.c
> > @@ -988,8 +988,8 @@ static int vfio_pci_for_each_slot_or_bus(struct
> pci_dev *pdev,
> >       return walk.ret;
> >  }
> >
> > -static bool vfio_pci_bar_range_excluded(struct vfio_pci_core_device *v=
dev,
> > -                                     int bar, u64 start, u64 len, u32 =
flags)
> > +bool vfio_pci_bar_range_excluded(struct vfio_pci_core_device *vdev, in=
t
> bar,
> > +                              u64 start, u64 len, u32 flags)
> >  {
> >       struct range r =3D DEFINE_RANGE(start, start + len - 1);
> >       struct vfio_pci_excluded_range *x; diff --git
> > a/drivers/vfio/pci/vfio_pci_dmabuf.c
> > b/drivers/vfio/pci/vfio_pci_dmabuf.c
> > index 7d1d34029b95..6f28cc285e78 100644
> > --- a/drivers/vfio/pci/vfio_pci_dmabuf.c
> > +++ b/drivers/vfio/pci/vfio_pci_dmabuf.c
> > @@ -193,7 +193,8 @@ int vfio_pci_core_get_dmabuf_phys(struct
> > vfio_pci_core_device *vdev,  }
> > EXPORT_SYMBOL_GPL(vfio_pci_core_get_dmabuf_phys);
> >
> > -static int validate_dmabuf_input(struct vfio_device_feature_dma_buf
> > *dma_buf,
> > +static int validate_dmabuf_input(struct vfio_pci_core_device *vdev,
> > +                              struct vfio_device_feature_dma_buf
> > +*dma_buf,
> >                                struct vfio_region_dma_range *dma_ranges=
,
> >                                size_t *lengthp)  { @@ -207,6 +208,11
> > @@ static int validate_dmabuf_input(struct vfio_device_feature_dma_buf
> *dma_buf,
> >               if (!len || !PAGE_ALIGNED(offset) || !PAGE_ALIGNED(len))
> >                       return -EINVAL;
> >
> > +             if (vfio_pci_bar_range_excluded(vdev, dma_buf->region_ind=
ex,
> > +                                             offset, len,
> > +                                             VFIO_PCI_EXCLUDE_MMAP))
> > +                     return -EINVAL;
> > +
> >               if (check_add_overflow(length, len, &length))
> >                       return -EINVAL;
> >       }
> > @@ -260,7 +266,7 @@ int vfio_pci_core_feature_dma_buf(struct
> vfio_pci_core_device *vdev, u32 flags,
> >       if (IS_ERR(dma_ranges))
> >               return PTR_ERR(dma_ranges);
> >
> > -     ret =3D validate_dmabuf_input(&get_dma_buf, dma_ranges, &length);
> > +     ret =3D validate_dmabuf_input(vdev, &get_dma_buf, dma_ranges,
> > + &length);
> >       if (ret)
> >               goto err_free_ranges;
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_priv.h
> > b/drivers/vfio/pci/vfio_pci_priv.h
> > index 6def038cb213..a969ae3025c9 100644
> > --- a/drivers/vfio/pci/vfio_pci_priv.h
> > +++ b/drivers/vfio/pci/vfio_pci_priv.h
> > @@ -55,6 +55,9 @@ struct vfio_pci_excluded_range {
> >       u32                     flags;
> >  };
> >
> > +bool vfio_pci_bar_range_excluded(struct vfio_pci_core_device *vdev, in=
t
> bar,
> > +                              u64 start, u64 len, u32 flags);
> > +
> >  #ifdef CONFIG_VFIO_PCI_VGA
> >  ssize_t vfio_pci_vga_rw(struct vfio_pci_core_device *vdev, char __user=
 *buf,
> >                       size_t count, loff_t *ppos, bool iswrite); diff
> > --git a/drivers/vfio/pci/vfio_pci_rdwr.c
> > b/drivers/vfio/pci/vfio_pci_rdwr.c
> > index 04aed725325c..e620798f9007 100644
> > --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> > +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> > @@ -475,10 +475,8 @@ int vfio_pci_ioeventfd(struct vfio_pci_core_device
> *vdev, loff_t offset,
> >       if (pos + count > pci_resource_len(pdev, bar))
> >               return -EINVAL;
> >
> > -     /* Disallow ioeventfds working around MSI-X table writes */
> > -     if (bar =3D=3D vdev->msix_bar &&
> > -         !(pos + count <=3D vdev->msix_offset ||
> > -           pos >=3D vdev->msix_offset + vdev->msix_size))
> > +     if (vfio_pci_bar_range_excluded(vdev, bar, pos, count,
> > +                                     VFIO_PCI_EXCLUDE_WRITE))
> >               return -EINVAL;
> >
> >       io =3D vfio_pci_core_get_iomap(vdev, bar);

