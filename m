Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988A4606A6A1
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GC8ufTAH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B053113291;
	Fri, 11 Dec 2026 09:30:46 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012044.outbound.protection.outlook.com
 [40.107.200.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89DCC113291
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:30:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tJ9ib90zT8nwoCz5vxhP0r5156YrgS+uJx4UJdaCOR3nOm4FEdMf+xn82ARVl4woCDtW+wYpjXdzxT4UUvMLrKWH2fgj2MhqgUP1NGnTdE/c6fe2fzMDjExxxFoCsqEmaGpGmH0Fqcwu6VYi0XKpmU21CYAyn6hrXQ1GWmkYUwrgtMT09YBbDUgRMh8hv7Z9FGz6M0HqNhTCKLSAWxIfe5w6oNfwbCI+h1k1esgmowG9FMcUNfTKef8IgUs0lWcJqebc+NEQSw5gzcg5s4uScW5FR5LISfJKeizIfRj0Gu1yqesl4gc09SgGGLurO9Ka5O3JVOttbLk46fCGPOPp1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H5XOkym3HMYVphERD93aXX2H4s0c1s6tNf+QrpDFcHw=;
 b=ZIpac6FsinsJvTO2ulJxjRsAvBnLc19/daWTwUyarqQySeU2mA0lIbOG3A9gNz7/wIMPAB234loRLiCbbEWkHHKIj2+ZSNC1eAbnQaVpJc20eEs/HodwZ8ktqOWz73qGh49XdR5SBNGyHqqOxte/xRLXrK//3CkRghYamKEDcDWIpidj2Z3pk8PlnwVwJpuKs7VyZUnwFO4Hx3n1UJyI9ACtm/XWtW3t6NuQu7T13Ocof2Wp4YjgzeiDTAYWAMvAS1+Age/ezUxZ069gGn6WRwxcyvX8gZ1V5ykaMmrsUrVWWtezLlOgKCrzQY90BGqIUSXYP0Csna4+2pM1eaEBGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H5XOkym3HMYVphERD93aXX2H4s0c1s6tNf+QrpDFcHw=;
 b=GC8ufTAHX67tRZQqdaBEOf2icPPcFvSkuKda67R3KZctoJ/iim2gkPbR0nkxAbdEVal3v4gIB4WrSVOJumB2eejGjhKGmjbVvwxNG6v9UOX7usC7P1gCauoUNnsHtcFGTadKbRfBs4fxnHIptfZPD6z5bpUJ9WqQPrRXoHu6mmPKvG4yB83heA1jliBROe1xK3wtTKv5E5tFPVsfqn3shSjzrWV5xo/0EtM1rjDijoDeYK33qiNRJmAZbPsKjz9vdxGQnH7bbE9Y79+ZmzmNU5s4FQk3wK8090+LuxoCHHlnGkLX2woOI6+AeSIKutWnODdrjUiITjDc99BnlQX47A==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by BN7PPFDE2ACDA69.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6e6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 09:30:34 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 09:30:34 +0000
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
Subject: RE: [PATCH v2 2/9] vfio/pci: Destroy the mutexes when
 vfio_pci_core_init_dev() fails
Thread-Topic: [PATCH v2 2/9] vfio/pci: Destroy the mutexes when
 vfio_pci_core_init_dev() fails
Thread-Index: AQHdhX7Y7klTrNbq4UeOtF0On3SlNrdTiZiAgAQGsyA=
Date: Fri, 11 Dec 2026 09:30:34 +0000
Message-ID: <IA1PR12MB90307B8187FF0C9372400F9ABD532@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-3-mhonap@nvidia.com>
 <20261208192825.443ecdb4@jic23-hlaptop>
In-Reply-To: <20261208192825.443ecdb4@jic23-hlaptop>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|BN7PPFDE2ACDA69:EE_
x-ms-office365-filtering-correlation-id: 356d1138-c92f-48a4-a022-08df5769686f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|56012099006|22082099003|18002099003|38070700021|261022105027099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|261021123027099003|261102130727099003|261021121427099003|261102123227099003;
x-microsoft-antispam-message-info: U0Dr46/NJhTXNU/w7GPn5vWkbw5TWwXMNYHsU/+wkGjSOUfYBh1zIPJ7WYSQ5EdKZNhZf/7kysmGfmOCc+fYotQWwVAZy+ga0TdrK3jLzLePfx1SF+5r082vWeClwzNGnPLCZWBucVnxOXIz1geoLattO/3ATe7CuDHwuIWvsPgwYlxMZ3VmT6rxg145Z09QSrd/0Nof0gfF6k3eyWObRxQgD2UZ+DRoFemGxmi2gPHVpJXZroPVheMJaWhoUyPOFBPoNf3ftqQaBJFsQnLdO0/4j2ucs3IJWmY9/3y5Vq7/hBvrRc2EHtJDKexiABeV2LYajpFmzYP+emk9JWvJUt2R7OJuLyyTVvv4b5GV1VYcvZMwECL+oZCh7vOByHWQcck1DcyyyaF8v7WiwKsWAk/MBhWK+PZipTN0ez9ZMLz00JMDmPTaLjZGH2VbEnjv0znjue/li317mIpVxZQvuo12eBt7ffuxkPsymCTI8e/i/3WypepNJdP+KYjRpyeMWLIatco4eD5qS7CA2qxnDdzG0xzvMtQJy1sK9D0W8Vlbu32tJY5cP/QZTgcjI6O2+Cq6ElnBPXsNBehBpgDxL0iipE1GN8QAhceFyuQyZ43Vmw8FRWhh1IiNtJmenpTZVbxJ1WLXSSMKzMkJmUaQzZH3qKpQeL1gl1EuRwRVoIjkA4pYbMn8o7POG3mUhQAs7dZEOMCmIlsuXorRDNybB7VLgRzlO3gJMg69j86Kefc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB9030.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(38070700021)(261022105027099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261021123027099003)(261102130727099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ogsx4XPCJmFPDoqMuUyWgwM1nfpvy0BJGS38BBYUU0LNwQCeH1XL8QdyzsbV?=
 =?us-ascii?Q?M1WF4ONzo2DkRTfTut0x4RbjPIFTTcocvff3w8rcyc7eNzEUDqIMMDJ0MLBm?=
 =?us-ascii?Q?3CJ2dI9ywyo6N2SPbk5vBsgewrP3o6Tn1D2+ePtKbbaFLzrHLNl3aBxxhUbe?=
 =?us-ascii?Q?VK+IP/Xx1RsB3C93mklkJxpsicWCbj+lbrgXUgATt3R0RTqesjKhiumb+54w?=
 =?us-ascii?Q?BJiXElwBcfuMQXWKZ/BOC0intYvgpALn34iOmFj9ASC0UrFBFso5xd8YM8fu?=
 =?us-ascii?Q?KgQjlvNEGDtTyYcYRYH7AdiZPn6PosOh+b3Qpi3Z7LgLsNUsNelGMqovuDdD?=
 =?us-ascii?Q?AbROI3AK4+AQ9eUQ/QH53+YEjnoxXVxYuNRINmIX0U5atR20eY3blqAzbg/z?=
 =?us-ascii?Q?pEpb5FIMMsVccNV8E75PKu60lmlElBorot/ZGVpaTXvEriOtnJXHCq1H6qGc?=
 =?us-ascii?Q?6O0njXOxBmIvPZaRXJniAT7AMBUEQzBVn0Z9X7GGphFBhfkj85ahNdRKSXhu?=
 =?us-ascii?Q?RbMAJ3h5/qX30ZnCZpxYDtxlce7UgFaH0uYJs0GaVr3xpBleTKoVnm+TLisI?=
 =?us-ascii?Q?fMNgoq++AK47z5vLhmy2QQizwMvflpRC7mD5tg4WLIHsqOiqIw7Ls9ZYvLFd?=
 =?us-ascii?Q?b9yuTnJvVO/4s403lLi4P2VDGfaHkpYR8ckjNUZ0xI2Olaef37X2im6Wv4ZA?=
 =?us-ascii?Q?mwPweYGsuWtm9FjIDKrxmgZFMLa0odRxTpJw7/h8HxUZ2vWU6VLFsrccpwN+?=
 =?us-ascii?Q?5YB2QwhZdalW+/cWwiWZdjzc0drY18FgI8q6j5pJdcgMrqkU7XuYgLWkupIU?=
 =?us-ascii?Q?fD+Hpd8uzCf1j6PWcu98heATjakTiL4r2vfn4wHlI3favWkY9tjmYCv5I3dt?=
 =?us-ascii?Q?n2wBMaPmrt2BUE407r1zfSNDB1LvwM94s7Oz7FBFREMRd5fV/ghuaQWZdbft?=
 =?us-ascii?Q?2lFcKxkTQVcFdIyNF+8fY+zCo+IjTESw+KZuaLXgdcwST230emATYhLkce+x?=
 =?us-ascii?Q?kX6JhYSG1SCwGOl9o5dnuHFj+Vn1DtVY/ILsAi9g99ocrCrA6hXgasiVf8HD?=
 =?us-ascii?Q?CN0bV4GQQwiGolKmsic2VRnpHJ/k0yyuoV2YH/C043C95KfoJaQtU0NqCNLl?=
 =?us-ascii?Q?0qCPy1iQ4mcpyesxEne5m/HsUXQAIrGhSX+XnYwVbcqY/grvlkFBSf4nNotV?=
 =?us-ascii?Q?gTCoPPPK+PEWDJ/shllMgwpudDYNlleHhuJ0EScVTU6sb3aDnKYlvDyovNFu?=
 =?us-ascii?Q?Z4n5encxnKD0imcbGg5N9UUJIzC1tymJ1p14mUgd6UDD0rS1WKrH0BHUuD+9?=
 =?us-ascii?Q?IeRKyhAZ6vuFU/4geeVFsDx04gjgzEoyfx1Vu/kW98zbYQL6fMq+gJUY/HGC?=
 =?us-ascii?Q?Tkk4MdPwJsj2UKtOaF13UOYmZKgSE/TDo5f7r5uQn1R125NN57HuKcvsHv0G?=
 =?us-ascii?Q?8SejqO+ZzV5av6uKRuJLf2AmP0F2RDEi7sUD70wBniN+dZSzaZW8W27IxOWZ?=
 =?us-ascii?Q?oS9oI5rQaJF5WoFwA1dWK92ySHDQ/y5/EbBUrE5c9+M1CmcuUofJH0ay9LiE?=
 =?us-ascii?Q?OgtHU66svzpSSBSfIXXUp8tvHGj9zYjdMQM8wRmgNmYE2JhM7nqp+qbXKrWt?=
 =?us-ascii?Q?TU8LxzjgLxEOPfc6oEvP5qRD8FNa4DB9XU3Qgv2M+EodYp6BtoRM6wqy6V4J?=
 =?us-ascii?Q?7ujD/A21IrRNYHJ0wtSZJ4q1wOzzWStXcOEJoieaMEzPj7pX?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9030.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 356d1138-c92f-48a4-a022-08df5769686f
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 09:30:34.4741 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IvtRn+m/wbTH+q39Iygo6r0Fxt4w9WsQ4T4f9EpPNGr85kvuJ8PGhIIngKCJRGuRCPcwyA6Cze56m5GMM+Jg9A==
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
> Sent: Wednesday, December 9, 2026 12:58 AM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: jgg@ziepe.ca; Yishai Hadas <yishaih@nvidia.com>;
> sumit.semwal@linaro.org; kvm@vger.kernel.org; virtualization@lists.linux.=
dev;
> linux-media@vger.kernel.org; dri-devel@lists.freedesktop.org; linaro-mm-
> sig@lists.linaro.org; linux-cxl@vger.kernel.org
> Subject: Re: [PATCH v2 2/9] vfio/pci: Destroy the mutexes when
> vfio_pci_core_init_dev() fails
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Sun, 6 Dec 2026 18:08:36 +0530
> <mhonap@nvidia.com> wrote:
>=20
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > vfio_pci_core_init_dev() returns the error of pcim_p2pdma_init() after
> > it has initialized igate and ioeventfds_lock. vfio_init_device() does
> > not call .release when .init fails, so the two mutexes are never
> > destroyed.
> >
> > Destroy them before returning the error.
> >
> > Fixes: 35c3503908d3 ("vfio/pci: Enable peer-to-peer DMA transactions
> > by default")
>=20
> As with previous, to me not a fix given only helps with very specific typ=
e of
> debugging.
>=20
> With the tag dropped,
>=20
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Thanks,
I will drop the tag in v3.

>=20
>=20
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/vfio_pci_core.c | 7 ++++++-
> >  1 file changed, 6 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_core.c
> > b/drivers/vfio/pci/vfio_pci_core.c
> > index fcbb2da860e2..92887de0c83c 100644
> > --- a/drivers/vfio/pci/vfio_pci_core.c
> > +++ b/drivers/vfio/pci/vfio_pci_core.c
> > @@ -2181,12 +2181,17 @@ int vfio_pci_core_init_dev(struct vfio_device
> *core_vdev)
> >       INIT_LIST_HEAD(&vdev->sriov_pfs_item);
> >       ret =3D pcim_p2pdma_init(vdev->pdev);
> >       if (ret && ret !=3D -EOPNOTSUPP)
> > -             return ret;
> > +             goto err_destroy;
> >       INIT_LIST_HEAD(&vdev->dmabufs);
> >       init_rwsem(&vdev->memory_lock);
> >       xa_init(&vdev->ctx);
> >
> >       return 0;
> > +
> > +err_destroy:
> > +     mutex_destroy(&vdev->ioeventfds_lock);
> > +     mutex_destroy(&vdev->igate);
> > +     return ret;
> >  }
> >  EXPORT_SYMBOL_GPL(vfio_pci_core_init_dev);
> >

