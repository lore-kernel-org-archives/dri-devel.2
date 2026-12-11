Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E305606A329
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GvaayU6S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9DB1E1132CB;
	Fri, 11 Dec 2026 10:03:55 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013005.outbound.protection.outlook.com
 [40.107.201.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5EA41132CB
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:03:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G5EFIRAKbtq46vkf0fCkTb31Dppmkeas2/8Lm6YrludxUi6lBPp2rtZiUMAOz6e/vOeT/gsCEbg88zOfWiysnNFQzDvoiQOL5onxOguNIXZvbfUFDlgRo+PxRaM2Qn3gcakRprob0xEV0cl+YK3mE1l1fGbviyW3N2rvUw9V6KP/sHSEzJUnG7j4EODBQlPXGKLSQFaNcKgFzM41YO/j+Pzt3K6RliIx9BPMUJ3TmYwSmMeI+ncVHcBLGqBZ8iC4aQNz55uB/YcvyYi98nigl3PU1lt91BCWnwVzuCmCMP9Sxq8qGYisOoA7kX/O+zk/2+6atLsgn5SizHRRoLwjaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1gwQ5oYBaWPSi0dDL/OlGkyyOZ5K70VbWsrmyF6jusQ=;
 b=B8sxPO7DS74xs5Zwd2Y/pBazR0bsfQ/F4yRxBDw5lHItwQdftJZQ3Xsb2UFFBSWkHtdUXgYid0TBkvZNVMbp0V72ndnRWSq2evEcQolPiQx27DSGm1VJVIT+anTNA0Bz5Gz76shnOOBJZvb9K9NOq6C49gI7tcUiFBm+HfBBZ+QycTc9ApqLI1frRFYCJn/eg2Bs63eoXFZ87tjonD9wLAvGzwZVEAswWr3rvA27iheNFs8uNAyLER1iBENYNQ+VjEsCtjXHFWX6GechtNByaH77mwiV0VfbmsdWcwb5ZzTjB2DlRuITMsFP2WblCrGoHRoKnjHPXMIlMGK3++7UCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1gwQ5oYBaWPSi0dDL/OlGkyyOZ5K70VbWsrmyF6jusQ=;
 b=GvaayU6STaEIpaPmnCrdPua3rCUBuKCubfnzO4zoIRgscx7qKZ/8mM+HD8bNDSnc7NJMfXu62LQLo0qmYThKV/3t7F3JkKaYZqqWKIr+U3GG1muH3ir+1lY0rwnZgpJSD8YWWOpUEiZyABwGtW5RGzyIgRJ1zw7TdruwiPznWLZw9Eirfp6GaYeskiLi//uhMuF0B0quqno3gY89z8hyTHoHjlvr8VPgEmikhVxl4jylp72YdP8mOLg+T8DDXaZKzfK1FSDZKZd5FvxANWWGRaSVDkHclEdPJxOEG1qPDkC7WyGCd+juffzf8927WqDmfpngLmE4EnzvoqU9W6wgww==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by SA1PR12MB7245.namprd12.prod.outlook.com (2603:10b6:806:2bf::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 10:03:44 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 10:03:44 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Richard Cheng <icheng@nvidia.com>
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
Thread-Index: AQHdhX7jDSnXCYaR+Uy0yJThh+LFvbdUTYUAgANTO2A=
Date: Fri, 11 Dec 2026 10:03:44 +0000
Message-ID: <IA1PR12MB90301A6EE6A8D4A2F15CF6BBBD532@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-9-mhonap@nvidia.com> <axj1yZ7hhinkxnZu@MWDK4CY14F>
In-Reply-To: <axj1yZ7hhinkxnZu@MWDK4CY14F>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|SA1PR12MB7245:EE_
x-ms-office365-filtering-correlation-id: 2bde42fd-cdf2-47a6-329b-08df576e0aa8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|4143699003|11063799006|18002099003|22082099003|38070700021|10067099003|261026140227099003|261022105027099003|56012099006|261026121527099003|261021123027099003|261028144727099003|261022075727099003|261009223027099003|261102123227099003|261021121427099003;
x-microsoft-antispam-message-info: jn7umAsr3k8EI4qZ4rSqfP/xSwdWjIsp/gcnBPVPHx554S8WBhQ57meM97vwC1a5Qrj+6+8idWC2B0NXojVi7etwZzgLLOutt9cRTK2f4Hk6qfe0DAQuDJEOIxrhJdpn+/VSSwnLYvIx2ayEMvlh3SFy4vEyAfryI6dSYkFQN21+SbGgTQX+TNgEZiXds39sl2y+Y6OJAWUW5k+sK9S93dQm3RsmvJl0dHeV06sBsYa02hIhFW5Y7Pdxcoqv1LajBgfjYhy/hSmq3RnjJALRRNxqcco3B8ND1pkoeWkCCGaOIOT25f0nqJJ/GsqV3PDGZwpW5JuMcnwQiZkh9/h2dOfu+V1O05mU2DzsjcxGZU6A3tAaAQ2K7JE28r73KUdLQSq80yHmPYZhKa9nefyuEJdPDJ6mXJ4ybOh53FySdDJUm4uY6MPYeJolkWtBpkwrXb1g7ziJRwt/N5YdICew7VJsX4hH3mPSK8TTWsnHYQ5NQQ9w8NcKy22kt3V9b5b8RYQVg9hdnm/CVJp1bcpVVtI+KJyRRh1cLygyLYJ/TGsUZaqjueXUu0tNzqGl7XH31FDkx5ZlvYQgs3O1/liXf+3eDPh02UCx1HZYCLsc273/wDnD3iMZtf+KmHP/tU3f06HNdTiLVtK1NVvXOQq8IKhmDlgUku70gK6vWCxXmAlUvBs01/3qcNeKe90H2y6rmfnYTaLRZ9TTwXJKVMYV3Io+fBSOsGtzAB/I8vdrxG4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB9030.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(4143699003)(11063799006)(18002099003)(22082099003)(38070700021)(10067099003)(261026140227099003)(261022105027099003)(56012099006)(261026121527099003)(261021123027099003)(261028144727099003)(261022075727099003)(261009223027099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?3KtXarbfcSPActjhULbxmkAfc43DavTpY7eiJt4qphvlVQO/5Bv2z2lzdupP?=
 =?us-ascii?Q?9Ufr8neos79urO3XKHuqr1p2nMwupADXnf8qDCDEcxz0SLtnlQ3kn+2R/eIJ?=
 =?us-ascii?Q?dx01CRKYnnU3oSisxxbawQe+NNmQJTq3lwLcEopqgu4f7vr8nZx6Ie1vGP4f?=
 =?us-ascii?Q?I0IMMp3xr+ffGF3gIRVjBpJuu2OjxyFCy1SIi8RIWUNR3qfLluUApbi2h1rw?=
 =?us-ascii?Q?cQTs2L6VjkCBDYUGf+rZQnZM43HEqOJ6cVpR4+BbkEz7WWN/ngLdc/4M3NUA?=
 =?us-ascii?Q?U+NT2Tj5sKChjnidhuFFjSTyTQlwxnKCJHMmggKHRWwCYH+VoJvenEjrOWvU?=
 =?us-ascii?Q?ffwDzhqr5cEhGxlRsn9TDB5NXkX9yiyKd41FkFkzCiZqRtPKV2FiKgYIbuCO?=
 =?us-ascii?Q?ILWI8uo4Ay//q4xVl/MyYDu1sQF2Dr1PuXEYRWYScdCMyGqgmRr5U9+acrur?=
 =?us-ascii?Q?LPp8VnCX3knlOAjEqaIZM/Ye8U2RZqkbDR1xDJCcYaS5BTFyoSBwZfHkZkMB?=
 =?us-ascii?Q?jbdr76F0SA+2VNF1VG+0Mu+lnNZYO5dvd0W15H4PLjFgN6qYGkRyBx/v7c4K?=
 =?us-ascii?Q?HTc+j4KyL2W0H3k2oORw94XbZPGhxqKfa6fNyFq/NtdGZk3tMwj5XD7jxuvd?=
 =?us-ascii?Q?hxhL/GOGcI/8zetpgL7XOVFWgAcRhu5b1l/NyZCBa9YIOcgQXQEU/U5n6hPf?=
 =?us-ascii?Q?BpoPkrcPzGqFWkJuZc3IAqRd134C7pTATfdi7yJ40Q2ZgalxmBHO2ncHB41E?=
 =?us-ascii?Q?zdU6Ieggvqjdr9e2Zonu5L7ud0zx4y5iEPEke7Tc2Cpa+Sr9dkhlIxOtqPOr?=
 =?us-ascii?Q?9RQNgvSA8NpDzR4+c+AR6VlN6PAcTVQDVIrSRdbrY4nOnD0YxPMM/YMYr+Nh?=
 =?us-ascii?Q?C5ehOH5dMT9+HVlPPOnM+bvi0D1i3sT91fDNWwyz6ke5SqAfXu7hapihOdxZ?=
 =?us-ascii?Q?7pSbPFukbLgiHuIQa+AfB0XVp8XGAo2YPwQJLJEsZ1jw66tlu1AQcL9oVgrJ?=
 =?us-ascii?Q?KzoO4IJOCIY2wPpb6eX2HppTBlo8YoNDdKlXNltpy7hQP1TkkeNMEy3fhKEH?=
 =?us-ascii?Q?3e3iMLr/bS8a2vYuPkoSChlgXAfOjiLQ1y3n4ZbZNCT7Y1PrYFDPxlEe5r68?=
 =?us-ascii?Q?9z8Oc2SoUee+iOhgl7Hzy5T+Cx3dRon02z1AnyW0akuqkWUNPbH7GpvRgD2d?=
 =?us-ascii?Q?7OsCpgV9flfXemB9GfVyvaZ+993t85FjLspO3OMuEWy0iPl4vpZmGYPYcmj+?=
 =?us-ascii?Q?ug/uCjAZT8Y+lV+0H9ZytY6r9SaBiSuTSP2T1euTOo7xhiyjH87cUcsCAhvd?=
 =?us-ascii?Q?Nc1MMe3BqZaSb1IlS/+TQ+GbArKaGp4w/GPOIoOPryX268BfirBGEn6Tt1Dj?=
 =?us-ascii?Q?/hCGH1Nm3Ij4i9vrMGoeDGAGlxtEw3SDM6pKm0+myEYFVRJjLtdS3upk/e1f?=
 =?us-ascii?Q?OKsh/PQcHZ8vjO90+HxCMO355h17NuuMpW2oFyDulHZSZ9XYVzlykHVjOs4w?=
 =?us-ascii?Q?1AODpyaCu/ZI6LedYyIrjRpfVtY5TjowTdDcov5o1t5V/5Z/BhTN4EulmpRe?=
 =?us-ascii?Q?8SksJVuEpQHWYB+MR2NQa/loQEbBAHvPT4zrgu1x8kNIKfbx7bPzng9FCxHD?=
 =?us-ascii?Q?E1g0JdkyRUBzuB6KWK9CLp2yq2qSxB3vfoK73dCxnKHsXewrL9bd+24ltlav?=
 =?us-ascii?Q?kPZLtQQ0qHogFDJyNtoQ3As+//Lz4URLGSkLcp4OtMCOY9iU?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9030.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bde42fd-cdf2-47a6-329b-08df576e0aa8
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 10:03:44.6382 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /6Y88v9rOoaEm0+qqHEdzx3nBXkkRVjFRejnEsY449e8bjcbtTFSpzP/iMmDoaS42GefHVJd3ZrHDqDuUp2uwQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7245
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
> From: Richard Cheng <icheng@nvidia.com>
> Sent: Wednesday, December 9, 2026 12:40 PM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: jgg@ziepe.ca; Yishai Hadas <yishaih@nvidia.com>;
> sumit.semwal@linaro.org; kvm@vger.kernel.org;
> virtualization@lists.linux.dev; linux-media@vger.kernel.org; dri-
> devel@lists.freedesktop.org; linaro-mm-sig@lists.linaro.org; linux-
> cxl@vger.kernel.org
> Subject: Re: [PATCH v2 8/9] vfio/pci: Add per-BAR excluded ranges and put
> the MSI-X table on them
>=20
> On Sun, Dec 06, 2026 at 06:08:42PM +0800, mhonap@nvidia.com wrote:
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
> >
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
> >  	struct pci_dev *pdev =3D vdev->pdev;
> >  	int ret;
> >  	u16 cmd;
> > -	u8 msix_pos;
> >
> >  	if (!vdev->disable_idle_d3) {
> >  		ret =3D pm_runtime_resume_and_get(&pdev->dev);
> > @@ -629,22 +628,7 @@ int vfio_pci_core_enable(struct
> vfio_pci_core_device *vdev)
> >  	if (ret)
> >  		goto out_free_zdev;
> >
> > -	msix_pos =3D pdev->msix_cap;
> > -	if (msix_pos) {
> > -		u16 flags;
> > -		u32 table;
> > -
> > -		pci_read_config_word(pdev, msix_pos + PCI_MSIX_FLAGS,
> &flags);
> > -		pci_read_config_dword(pdev, msix_pos + PCI_MSIX_TABLE,
> &table);
> > -
> > -		vdev->msix_bar =3D table & PCI_MSIX_TABLE_BIR;
> > -		vdev->msix_offset =3D table & PCI_MSIX_TABLE_OFFSET;
> > -		vdev->msix_size =3D ((flags & PCI_MSIX_FLAGS_QSIZE) + 1) * 16;
>=20
> MSI-X table location and size used to be re-read at each open.
> With this change they're read once at bind and never updated, while
> vfio_pci_get_irq_count() still reads PCI_MSIX_FLAGS on every call.
>=20
> How can you guarantee the table size/location won't change during vfio-pc=
i
> stays bound ?

As per PCIe spec, Table Size, Table BIR and Table Offset are read-only (PCI=
e r7.0
sec 7.7.2.2 and 7.7.2.3); also kernel interface in drivers/pci/iov.c refuse=
s the change
in this with -EBUSY. So it cannot change while vfio-pci holds the device.

In QEMU code also I see MSI-X registers are read during device realization =
and sparse
Mmap areas in region info come from the same ranges. QEMU will also fail in=
 that=20
case for devices which change the table location and size.

>=20
> > -		vdev->has_dyn_msix =3D pci_msix_can_alloc_dyn(pdev);
> > -	} else {
> > -		vdev->msix_bar =3D 0xFF;
> > -		vdev->has_dyn_msix =3D false;
> > -	}
> > +	vdev->has_dyn_msix =3D pdev->msix_cap &&
> pci_msix_can_alloc_dyn(pdev);
> >
> >  	if (!vfio_vga_disabled(vdev) && vfio_pci_is_vga(pdev))
> >  		vdev->has_vga =3D true;
> > @@ -2165,6 +2149,117 @@ static void vfio_pci_vga_uninit(struct
> vfio_pci_core_device *vdev)
> >  					      VGA_RSRC_LEGACY_MEM);
> >  }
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
> > + *
> > + * Return: 0, -EINVAL for an invalid or overlapping range, -EBUSY
> > +once the
> > + * device is registered with vfio, or -ENOMEM.
> > + */
> > +static int vfio_pci_core_add_excluded_range(struct vfio_pci_core_devic=
e
> *vdev,
> > +					    int bar, u64 start, u64 size,
> > +					    u32 flags)
> > +{
> > +	const u32 valid =3D VFIO_PCI_EXCLUDE_READ |
> VFIO_PCI_EXCLUDE_WRITE;
> > +	struct vfio_pci_excluded_range *x, *pos;
> > +	struct range r, bar_range;
> > +	u64 bar_len, end;
> > +
> > +	if (WARN_ON_ONCE(refcount_read(&vdev->vdev.refcount)))
> > +		return -EBUSY;
> > +
> > +	if (bar < 0 || bar >=3D PCI_STD_NUM_BARS || !flags || (flags & ~valid=
))
> > +		return -EINVAL;
> > +
> > +	bar_len =3D pci_resource_len(vdev->pdev, bar);
> > +	if (!bar_len)
> > +		return -EINVAL;
> > +
> > +	bar_range =3D DEFINE_RANGE(0, bar_len - 1);
> > +
> > +	if (!size || check_add_overflow(start, size - 1, &end))
> > +		return -EINVAL;
> > +	r =3D DEFINE_RANGE(start, end);
> > +
> > +	if (!range_contains(&bar_range, &r))
> > +		return -EINVAL;
> > +
> > +	list_for_each_entry(pos, &vdev->excluded_ranges[bar], entry) {
> > +		if (range_overlaps(&pos->range, &r))
> > +			return -EINVAL;
> > +		if (pos->range.start > start)
> > +			break;
> > +	}
> > +
> > +	x =3D kmalloc_obj(*x);
> > +	if (!x)
> > +		return -ENOMEM;
> > +
> > +	x->range =3D r;
> > +	x->flags =3D flags;
> > +	list_add_tail(&x->entry, &pos->entry);
> > +
>=20
> Hmm can we keep "pos" just inside the loop instead of using it outside ?
> if you want a var that can live throughout the function lifetime you shou=
ld
> explicitly name it.

Ack.

>=20
>=20
> > +	return 0;
> > +}
> > +
> > +static void vfio_pci_free_excluded_ranges(struct vfio_pci_core_device
> > +*vdev) {
> > +	struct vfio_pci_excluded_range *x, *tmp;
> > +
> > +	for (int bar =3D 0; bar < PCI_STD_NUM_BARS; bar++) {
> > +		list_for_each_entry_safe(x, tmp, &vdev-
> >excluded_ranges[bar],
> > +					 entry) {
> > +			list_del(&x->entry);
> > +			kfree(x);
> > +		}
> > +	}
> > +}
> > +
> > +static int vfio_pci_exclude_msix_table(struct vfio_pci_core_device
> > +*vdev) {
> > +	struct pci_dev *pdev =3D vdev->pdev;
> > +	u64 offset, size, bar_len;
> > +	u32 table;
> > +	u16 flags;
> > +	u8 bir;
> > +
> > +	vdev->msix_bar =3D 0xFF;
> > +	if (!pdev->msix_cap)
> > +		return 0;
> > +
> > +	if (pci_read_config_word(pdev, pdev->msix_cap + PCI_MSIX_FLAGS,
> &flags) ||
> > +	    pci_read_config_dword(pdev, pdev->msix_cap + PCI_MSIX_TABLE,
> &table) ||
> > +	    PCI_POSSIBLE_ERROR(flags) || PCI_POSSIBLE_ERROR(table))
> > +		return -EIO;
> > +
>=20
> Originally, the read happen after pci_enable_device() and the function re=
set,
> and its result wasn't checked, now it happens at bind, and it can fails w=
here it
> used to succeed, I think the change is correct, but have a problem here, =
if the
> device is inaccessible, e.g. return all-ones, can the bind fail cleanly ?=
 read an
> inaccessible device doesn't seem a safe choice.

Hmm, before this series the all-ones values at open will give a BIR value w=
hich
will not match with any BAR, so the table was not excluded at all. Failing =
the bind
seemed safer here rather than binding without the MSI-X protection.

Thanks,
Manish

>=20
>=20
> > +	bir =3D table & PCI_MSIX_TABLE_BIR;
> > +	offset =3D table & PCI_MSIX_TABLE_OFFSET;
> > +	size =3D ((flags & PCI_MSIX_FLAGS_QSIZE) + 1) * 16;
> > +	vdev->msix_bar =3D bir;
> > +	vdev->msix_offset =3D offset;
> > +	vdev->msix_size =3D size;
> > +
> > +	if (bir >=3D PCI_STD_NUM_BARS ||
> > +	    offset >=3D pci_resource_len(pdev, bir)) {
> > +		pci_warn(pdev, "Invalid MSI-X table location (BIR %u, offset
> %#llx)\n",
> > +			 bir, offset);
> > +		return 0;
> > +	}
> > +
> > +	bar_len =3D pci_resource_len(pdev, bir);
> > +	size =3D min(size, bar_len - offset);
> > +
> > +	return vfio_pci_core_add_excluded_range(vdev, bir, offset, size,
> > +						VFIO_PCI_EXCLUDE_READ |
> > +						VFIO_PCI_EXCLUDE_WRITE);
> > +}
> > +
> >  int vfio_pci_core_init_dev(struct vfio_device *core_vdev)  {
> >  	struct vfio_pci_core_device *vdev =3D
> > @@ -2185,6 +2280,12 @@ int vfio_pci_core_init_dev(struct vfio_device
> *core_vdev)
> >  	INIT_LIST_HEAD(&vdev->dmabufs);
> >  	init_rwsem(&vdev->memory_lock);
> >  	xa_init(&vdev->ctx);
> > +	for (int bar =3D 0; bar < PCI_STD_NUM_BARS; bar++)
> > +		INIT_LIST_HEAD(&vdev->excluded_ranges[bar]);
> > +
> > +	ret =3D vfio_pci_exclude_msix_table(vdev);
> > +	if (ret)
> > +		goto err_destroy;
> >
> >  	return 0;
> >
> > @@ -2200,6 +2301,7 @@ void vfio_pci_core_release_dev(struct
> vfio_device *core_vdev)
> >  	struct vfio_pci_core_device *vdev =3D
> >  		container_of(core_vdev, struct vfio_pci_core_device, vdev);
> >
> > +	vfio_pci_free_excluded_ranges(vdev);
> >  	mutex_destroy(&vdev->igate);
> >  	mutex_destroy(&vdev->ioeventfds_lock);
> >  	kfree(vdev->region);
> > diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c
> > b/drivers/vfio/pci/vfio_pci_rdwr.c
> > index 66616dfbe63e..f4654b565da8 100644
> > --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> > +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> > @@ -251,7 +251,8 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device
> *vdev, char __user *buf,
> >  	struct vfio_pci_excluded_range x =3D {
> >  		.flags =3D VFIO_PCI_EXCLUDE_READ |
> VFIO_PCI_EXCLUDE_WRITE,
> >  	};
> > -	LIST_HEAD(excluded);
> > +	LIST_HEAD(rom_excluded);
> > +	struct list_head *excluded;
> >  	resource_size_t end;
> >  	void __iomem *io;
> >  	struct resource *res =3D &vdev->pdev->resource[bar]; @@ -288,7
> +289,7
> > @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __us=
er
> *buf,
> >  			return -ENOMEM;
> >  		if (rom_start < end) {
> >  			x.range =3D DEFINE_RANGE(rom_start, end - 1);
> > -			list_add(&x.entry, &excluded);
> > +			list_add(&x.entry, &rom_excluded);
> >  		}
> >
> >  		/*
> > @@ -300,23 +301,18 @@ ssize_t vfio_pci_bar_rw(struct
> vfio_pci_core_device *vdev, char __user *buf,
> >  		 * worked reliably for years before qword access is enabled.
> >  		 */
> >  		max_width =3D VFIO_PCI_IO_WIDTH_4;
> > +		excluded =3D &rom_excluded;
> >  	} else {
> >  		io =3D vfio_pci_core_get_iomap(vdev, bar);
> >  		if (IS_ERR(io)) {
> >  			done =3D PTR_ERR(io);
> >  			goto out;
> >  		}
> > -	}
> > -
> > -	if (bar =3D=3D vdev->msix_bar) {
> > -		x.range =3D DEFINE_RANGE(vdev->msix_offset,
> > -				       vdev->msix_offset + vdev->msix_size - 1);
> > -		if (list_empty(&excluded))
> > -			list_add(&x.entry, &excluded);
> > +		excluded =3D &vdev->excluded_ranges[bar];
> >  	}
> >
> >  	done =3D vfio_pci_core_do_io_rw(vdev, res->flags &
> IORESOURCE_MEM, io, buf, pos,
> > -				      count, &excluded, iswrite, max_width);
> > +				      count, excluded, iswrite, max_width);
> >
> >  	if (done >=3D 0)
> >  		*ppos +=3D done;
> > diff --git a/include/linux/vfio_pci_core.h
> > b/include/linux/vfio_pci_core.h index c13d3e5ef6b1..d8e6dd6c6a2c
> > 100644
> > --- a/include/linux/vfio_pci_core.h
> > +++ b/include/linux/vfio_pci_core.h
> > @@ -152,6 +152,8 @@ struct vfio_pci_core_device {
> >  	struct notifier_block	nb;
> >  	struct rw_semaphore	memory_lock;
> >  	struct list_head	dmabufs;
> > +	/* Set before registration and freed at release: readers take no lock=
 */
> > +	struct list_head	excluded_ranges[PCI_STD_NUM_BARS];
> >  };
> >
> >  #define VFIO_PCI_EXCLUDE_READ	BIT(0)
> > --
> > 2.53.0
> >
> >
