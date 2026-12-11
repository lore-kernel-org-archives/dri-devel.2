Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511BA606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IQpvD/vQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B25F1113295;
	Fri, 11 Dec 2026 09:31:12 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012049.outbound.protection.outlook.com
 [40.107.200.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7998A113295
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:31:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DjGzLL7TCqzBtD/4c6VZj+gwTjbj1QYkZ0WajJMLMEaADiuQHTNPVX2fkk7ouTs3YvDbNoXkxj1MMMvCLpAYcc2oaiJcQUNa0/zoCaSfG2JaohXlA5AqDXPUsrxGPbieSc014w7x4nOEpoeptXJpovsTKCVIdmlYbG4VsVRpOvwEsiWK2MHLLSZUp1tUfjxS4zv0NVw2h82iGGVIGmM86DAs3/nUNRi2+GE/FMRIw6IYZrFC1pWaAqd7dJfpursXFLwypwrJORsMnGrd+S0otlYIsnLRXgyuj7tuXyzYrcrGP9rjtisrcv7svPPb7LoyosHjXS4fxOR3oaApjhx3Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d9zcdO26+9LVzwn0NwH+PJNHYRsL22zxxL5V4S6GxKY=;
 b=k6di7cCBXwMwBGySssn/XiIthrqVpIgbE1g+uVNJ6HJTjnvjaL7D2+6pPeCqpqBOGt9DxVExWJzal5qo/m58x3yH4K64yXhQvUIvT/LMw9oUZ9VLSPw4/vS0Z5VbOQWOkkegqRKQpgHkDdEXaiEY6DOn+AbBPcFToT1WYSI2HVgwGhAbMGgOkbluiErV1fFST/KQcgnhvaDoMKGhTfh9yb5BokdCMlcsyj4UiYdduxWoDTdMSp5CD0FQYGEE2w2/FN6ywp44ubJkfNgUITWKTAvYNGpuUCEYY4GBoMn3yjJTyRtGar7MmhDg9Ogn3cWeb9IoQlOI8qbqbTIAxrPXIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d9zcdO26+9LVzwn0NwH+PJNHYRsL22zxxL5V4S6GxKY=;
 b=IQpvD/vQFv3v8PtLwXMdsCcjxwcVpnMBkMWN2EO/uI+PkpkhURRhoZWXXNfqNxz4QSo1keBXuRPeplsWFqxsFFa2VyhHdZc8Yp/+G2p8vQ65e1CpxnFTT/LWz+4kxO0Bowe8LIUv/irocTAFp6N8rmEczdFJkBkT3ksYbirRi72wbbrDd8h0ncAGNZsGZXQedWU1zEjq76Jaja+HQl0iy3p22/f6MeV/bKKUUwE18VuD7NmEhAsfjY8wfhmAU5ZzT6lrZE9BzFU+KIpbTfhxy5CJSaXEzh7hYI03e/dPCaOcE5T+UqyolQW0wOBpB6tyykPltSl+DRhJ5NwFUFKWPQ==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by BN7PPFDE2ACDA69.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6e6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 09:31:03 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 09:31:03 +0000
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
Subject: RE: [PATCH v2 7/9] vfio/pci: Take a list of excluded ranges in
 vfio_pci_core_do_io_rw()
Thread-Topic: [PATCH v2 7/9] vfio/pci: Take a list of excluded ranges in
 vfio_pci_core_do_io_rw()
Thread-Index: AQHdhX7kbFcAToVc802toUmMo4zwmrdSl6sAgAT6fMA=
Date: Fri, 11 Dec 2026 09:31:03 +0000
Message-ID: <IA1PR12MB9030DA1641632987A5859DB9BD532@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-8-mhonap@nvidia.com>
 <20261207220232.10fd380c@shazbot.org>
In-Reply-To: <20261207220232.10fd380c@shazbot.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|BN7PPFDE2ACDA69:EE_
x-ms-office365-filtering-correlation-id: c59d1b8d-144c-49c0-a8e2-08df576979ac
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|56012099006|22082099003|18002099003|38070700021|261022105027099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003;
x-microsoft-antispam-message-info: YbkmxSsP6+vn1GRRPbLrUMzNXbhCUqwAkKJ+HoZOS8yin/jYHiIMCifwpaZe9VjfuswLyOLjizVOxAha03mV0RBG4n8AxAlIpdnrKgq4K1kKo75ymb7k59HCfNxPJ/Dm5LQgdtPRqeh44epcb7Z/tTPJNz7GjeEXBRo2RQWL2wU3k+l3M6AlX+OtU1b5raQbKl92P8EurFWgYpIlQCZgEgUW2WnbuuzkF0M/EGHQnVBM2G+1OoQ0WI7oJFJLVLZQpXs3AAtxFUoWEudmuPWZFVxkov6pFyUNtgYFlgav3hVnzsOkWMaK1ZPTRrynnpwBoES5MTw3ODI1Jf6ggoyX13CQ/wIszUJO42X8HbNku1N7OFiy4OUEKloBhoPWvqEWEYc8IL2uTj+HJkFKpN0oYNfFDpmTiP/b2Ol8gfAfHU6u3OcJo3MiTnmGa7pZ5MgzFDV1+oL8f2SzY/MicXaIimzD5h4WtDZfcA79GgnKtAYQLYP2+4DuV4EpGvv/uNYqKdkCAXgVpTdSVEnUb81cOc96NqZri/LkljI5210HjPrXpd/uBWjROmySRHQ5P7y17k64J3yCnJYul7qwX4ZoD1caf8mNvK90FCpm8+Dc7x3hdSJmt7Ax5ImPOT6hTJO+wHBhOLcP4NuGgfjUgl+fd4LBumderddRZZ9ASH3MZFwd7VAi7IXbvUirU2uVUCBkqWDSjFIkj8XRcca4usd0SIIhsZD5cW2OQswzCe45FCs=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB9030.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(38070700021)(261022105027099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?LdDJT1NRPrZ4DgskZvWl19FiuT2SPa+aAOjP/70nLVKfulv5Y1vtJS5CA1tn?=
 =?us-ascii?Q?D9RyOaX9jr2ha/dRgw2Sh/49hHxQffu5ofCAvAzEKLbJpNK6dRWPQE0Q/YWM?=
 =?us-ascii?Q?mvANjS5EpXlPg0JTgk0q6BSLozA9GzC+GlT5LLkCemtLJnquiah8U0eOrB3s?=
 =?us-ascii?Q?1otfn+PbMZm6Um52fqK0RKwg6mOoBsj8iVOYPTfILamDrPHdRmfdQ87K8tEK?=
 =?us-ascii?Q?GwlAauPEeZh/Pd6fNABb9ugx+x7lrFf4eULab/rvRu+ACUSnSVATdnTQlLWs?=
 =?us-ascii?Q?MNMx5gUq4olMJjc6ORRuzrrMZaTm8pEmHcBqy6qes5cTqOwRawiIq+Ak1W2t?=
 =?us-ascii?Q?AIwNf3nKinrMv2sqBTpXWCaUY4ODGGM51FOcrjiGzJB34SfhSXMHZGhJDFJ/?=
 =?us-ascii?Q?xc++1unRjckjfpHlxyOwD5aczebHXIr/b0CVwyRZWwuRnHxJECK7vh6IODOa?=
 =?us-ascii?Q?VDr6Zw6rQ8xnz4RjaXaxPIA9ei0cTQ9ikQv0DuZ7L3/Ui1j/wRz+VKn+tTW1?=
 =?us-ascii?Q?TAcnN/NU8xn0Z3UrU328YEGf9C+m6mlBdtOxaetW/vO/DdbTZdskVn3559Qg?=
 =?us-ascii?Q?xzkQEI4LZVlC8cOtm8r3eNzRk7Vk6qNMqrkv6bYW7NtxMiNW3UmFuHv7LFng?=
 =?us-ascii?Q?VQ292KGm+StaL6zfhVsZYC+yc1HH/Snbg61Mv2yqNuQckOm0MFS6v5CjB1oV?=
 =?us-ascii?Q?FwKMdxWy3fulpP235xMHsgsUwjCWcne8HEp9l0+DZ7TVL8oZGwxxxHCcFjaF?=
 =?us-ascii?Q?E30VrCfRflXbJYztUiCE2CPy0ywyqEQX92vRPqbFlNJz3E0l/Fbq0PsbhBVq?=
 =?us-ascii?Q?QyeTAsdQFUuv97qMrqxSblYg+d6tkryaUobVoxdImZAsq38+ruqICulif2e3?=
 =?us-ascii?Q?cnkgLgMKVpB27xr/I6KPd1Brl4pmNEhgooNKEZPHrzLYDmOZciul7g2MMkq5?=
 =?us-ascii?Q?ZeRHG33CTM/BcxbpEhJgKVpql0+ngK9AI8hdvORgAB/s5hvfTZO0aL9YkxtW?=
 =?us-ascii?Q?m6wbuQuOdPFzcMmMG+mA3Hir+3hUeJvNDux2swOCHDBJPpTodK1ACssNaKuZ?=
 =?us-ascii?Q?6zyn3HQoW1YWf2uJtni9yj9HtK62TUb+au++UdFuA/7OO1i926ygoZXk6hWA?=
 =?us-ascii?Q?gAzDw3iPR9DjJyuA3suf7vCCxQlLkRnVSoBDlm383p4BnxJbj1juDw3VN51X?=
 =?us-ascii?Q?/CIZ5baFb8c8EZlhp7zA3s3yF6VyiTfnSbu4S/49o9U5BpcKDzt64ZmwZBaO?=
 =?us-ascii?Q?myc8RkBuS9J0Ex1hKCtZuau18BcRzsnvBe6HQyQcLNem6s+vDkbeXSfFmsjV?=
 =?us-ascii?Q?QlV3N2bJhsgt432JABg1s8veN2aSIuCYCE6K3OiwwoFGA51KdPxVUfTks7M4?=
 =?us-ascii?Q?vJZGVMmEBEvxGszRiR1kB+L0yszX5Cg0MMFFlena96vusrn2ewQjacp93Idr?=
 =?us-ascii?Q?RSo6W8IOZplp4uMiZ/Qt4a174M+QyvPaQVBsXrV9ewvYG4jvt/IFxwvFxkUm?=
 =?us-ascii?Q?cIPF3mH2kWHrvKJqFMpTZ6SrDtI58PaguYA2uLx621J5Kjc9FW+e4MKQqgsk?=
 =?us-ascii?Q?FeXjm1lkBhFKPRs1B09FEzWRbxncljAPcTkuq9JJhYs9FzuzlLIws16b/Mey?=
 =?us-ascii?Q?P2LU1lhAnO04wsfUtkyjVGCDLai4+3+UEAQ5LgoYs018JFu+ioxfQI3sGba6?=
 =?us-ascii?Q?XF6o8vQ41aL9nuU/90rZ7TGVA5/bjrdap2CYT4tauWgmwmhh?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9030.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c59d1b8d-144c-49c0-a8e2-08df576979ac
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 09:31:03.4008 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: A+mXs9JppkR/XNC57hYJxZtd2CkzLIcHuxa5I1vBSA0meMJ/+GM74onX07A/ql1cYYpuY8R62+Uny9Tz0YBqGQ==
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
> From: Alex Williamson <alex@shazbot.org>
> Sent: Tuesday, December 8, 2026 10:33 AM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: jgg@ziepe.ca; Yishai Hadas <yishaih@nvidia.com>;
> sumit.semwal@linaro.org; kvm@vger.kernel.org; virtualization@lists.linux.=
dev;
> linux-media@vger.kernel.org; dri-devel@lists.freedesktop.org; linaro-mm-
> sig@lists.linaro.org; linux-cxl@vger.kernel.org; alex@shazbot.org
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
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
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
>=20
> I get that we only have one excluded range on the stack here, but the MSI=
-X
> range cannot live in the ROM BAR and a comment to that effect is more cle=
ar
> than the list_empty() test.  This is short lived anyway, clearer for hist=
ory.
> Thanks,
>=20

Okay, for v3, I will move the MSI-X block into the else branch, after
vfio_pci_core_get_iomap(), so it runs only for the standard BARs and
it will not need the test or a comment. Patch 8 then replaces that block
with the per-BAR list.

Thanks,
Manish

> Alex
>=20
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

