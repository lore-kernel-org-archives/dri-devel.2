Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C33606A68E
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Sa2KqXLr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E663897FD;
	Fri, 11 Dec 2026 09:51:47 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010057.outbound.protection.outlook.com [52.101.61.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93CD310E393
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:51:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NJa6k9XYri9gZWB+C62fE3XVvyLoqtxQnk27dxbIdzxuX6bZpvLz8NqxWmG7rIQPgF8exwma5SixTWw3YKHEBTeGiSHC30FuXY0eCgFOneeGI9bkCwFHTeB7y5eC6sQ/PHG4ssavwp3MJSszBDmgho/qkIOBt0SXd5Y7uvYsJZlufscSP4TFkColK/ytAcyaBE8py1pzKCVkMZVQ9Ez18XUJnrqQ+fGdQPC3EHW+1ojKU3H5sg1U0q50jJJHaE/qoyz0uTYAjvuwmTAW3f2qMRxijr+Mym5lacYPEGzr+YIpeSRL4zInrTDvm0IGfDqkX/c68KTfWH7zEeMv+r2zJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BxqWMgjBsUHtn0pwWWutDfVHFNUf0nCLlSBtYcd64Vs=;
 b=Wlp0YOTxUTP6h9sJ/RXYsgyDDg1IZNSrl8zeCFVA4Uo7g60HeLtMoa304Hg0d2/yAcs8EA07IIvcN2VXchDn+eD8zrvi3+Fq+VaBu4fO28samvIdIbXbhQ1JoE/xhfEUouxK5iGDk2qcw8ALlzOztR0WwUp49DeDfc/Bz7TuriiRl0EipItBkNbKloorRCg3Nwk/jGobbkC/oxWosaWXBcXX3X7D0c1HfSRLuoh0KRsLz77dpSE6lzW5KZBEc/WAfAwH6zYI5ZyKf8wOUnU3jeIuuM1DDYwh19mVN+A2HmeMRFtrOKH1z9S9ZeKfBpfyGzRQi3ljK95fo/TJY7bQtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BxqWMgjBsUHtn0pwWWutDfVHFNUf0nCLlSBtYcd64Vs=;
 b=Sa2KqXLrMIkLtRl4Jskl7fJ9UqGu9NBD8mY9yhDFwbWTYpmhJvzP0ZVA1kLOlBK96/DsXX0X/eRnO4riNnGRfAhzocNceKyvgfW8yUJF0Rq3Zk2iisjUC0hx1i0pX8IBSh2cWeuZknikrpojNpgCNN6jGFZKIefmQ4A5RXOZj4ETR3CqIWo+dXxP81fqxemi3yXXfBg24QTMh0aEUEdKl/gBoQBKn/409XIO7ls3LWP5w76jQ6H1lEJFGFN2fFb4Uf+o4pOPXbcVAggEFblBjr6lJ+8jWy34UgiFTbRWXgtzgnJ+WdWnxyD7cWWBgoDbR00sFUPfNseZf2wtz+BaYQ==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by CY0PR12MB825472.namprd12.prod.outlook.com (2603:10b6:930:130::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 09:51:37 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 09:51:35 +0000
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
Subject: RE: [PATCH v2 4/9] vfio/pci: Refuse ioeventfds at an unaligned BAR
 offset
Thread-Topic: [PATCH v2 4/9] vfio/pci: Refuse ioeventfds at an unaligned BAR
 offset
Thread-Index: AQHdhX7aqh3Dnc2zC02Ytpdr3w0XU7dUTmyAgANP1KA=
Date: Fri, 11 Dec 2026 09:51:35 +0000
Message-ID: <IA1PR12MB903003C04E8BA31C10E5DF6FBD532@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-5-mhonap@nvidia.com> <axj-8ISeZ4AIReMA@MWDK4CY14F>
In-Reply-To: <axj-8ISeZ4AIReMA@MWDK4CY14F>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|CY0PR12MB825472:EE_
x-ms-office365-filtering-correlation-id: 71cf0158-fcd6-4511-3113-08df576c5840
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|56012099006|11063799006|4143699003|22082099003|18002099003|261026121527099003|10067099003|260925021911599003|260925021311599003|261028144727099003|260925022911599003|261022105027099003|261026140227099003|261102123227099003|261021121427099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: 6Nn0rtj9RMTkCOo16opM0f3YGKPpqnL++eB2H5GjCRzFRTyIg7eMIeA34fmMPrhxSNZQy3rt3/UR+qquJDo+UWlbjYngJyHDBQ7D2rIOvBEuFSaLLrXw+gVYFZZkdmHPJpHPXB0W1lt5HSrmceVZvdwMcCWB/lAk1ouZjfQcS+I9R/74e2FnrOWh9ow8vHFt2xoPJw/qroL90WFTRiVhX///cubrwxdi2XFXLRFvgRSXQjlMnmMm7/eKcQIzMSUcKZXyZuJ7xIiFXD+9i76Xm4sYdgDPXfv/MLwcNp6Ty4gAiVnsq1tgf3GVmMYFEayydV4a7PQScbUE1FKMG9lg8Boa/Tf5XEXcsUphQOrFi7X/L1WFOxfkqMUy0uuMNs9uNTPLrOmXP/n3c5jYMmxDPVh0+ms5V01B7IHJyKYPQgxrcgCfsL7tVDnch74eeGNdqfme0tbxLg6Jwi35Km8X8LAcqfcKdxmAvt4ff7/kV8VZne38Dlx7mGZPWkbEvZ9cAZXZ/fPx7RqwnplnocBrFxRwyblzzOt9j3ObG3JAviA6cDXP1tOcedOR3KY8j4PO9ZVB8HCWx8U3BbcnX4UtzZE3X7/0dvYmFANHaY761R63PhR6RDw1XcOY+kz3nKuV8ZFwUzROccFJYYRHAA0YL8X1yIXsokO4IzupfV16sA6BtM6JYgGQx5AtoUdIE8m52Anc8mkiTpx7TPwnH9Xb5GHotpwQBkDs2JjbHqSE9cc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB9030.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261026121527099003)(10067099003)(260925021911599003)(260925021311599003)(261028144727099003)(260925022911599003)(261022105027099003)(261026140227099003)(261102123227099003)(261021121427099003)(261009223027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?JMcdw15ByH4DtXKoRDrTE2oTTXLYJnXRhVW6BJrr9sSCVRPcBPwNn+CyCYbt?=
 =?us-ascii?Q?e6KzD3tx0YLKTdgmqxbfRF9TPbFTS6VDIsHayWjl4LduY8ZuwV0rnw+ZYQku?=
 =?us-ascii?Q?xSB9qYLMNtJ2MtkHa/qasYNTrNA71alB2FlINEBHzBYMqfCnmQzbpkD2V5Z/?=
 =?us-ascii?Q?fHmao+dkw1OsIXVDrVfS5gButdp/VxDld29l+ue6xbb80M2yfEUl763M1HS4?=
 =?us-ascii?Q?6pUzJl8cLZsJ9kqpKawE0StrBkPeYWLjCzNG9oTsFj5/bw1IQc3ekNSxFMYb?=
 =?us-ascii?Q?MP11jfq1rmPP4yJrUqEKwL7zj+a3bA45HDNF7Z02q86vBKPM7PD6KtGZ8bH0?=
 =?us-ascii?Q?FK2q0N9jPTZw+PRj/7KFYv3Of6of0JFkjagq2qQwLhy+cQVu7mOJyk01I5oZ?=
 =?us-ascii?Q?TXG5Dyh5pfHrFKeEEzSgE/Jqt59Y8+jGurPPLwv4Q+MplpXbZ3OEAM91Sq27?=
 =?us-ascii?Q?OYUkbbIcub8XZVQp5Phrb/Vm8jsp2PvtCTp8AUdpp+EUwneVO+CBaTF2fxyC?=
 =?us-ascii?Q?qI3eM1SW/F6rMS41G7Wdy7j35PYOuuzhKlgT+u9djfrJUW4FnIi6cDLh8PF3?=
 =?us-ascii?Q?yvlCz84pVB2cht9Q51yqIgDHuQKCWvXNgkproDY3b+/OCKxVd70gjbtxEbyv?=
 =?us-ascii?Q?HcmvhQ53L6hohG609eZVB9/fUmPxcCBGFTBeEIfXfO4RNUs0MmVl5X68KdM5?=
 =?us-ascii?Q?jESWLrgpOLuBaYGMkH55bOGC3nBa1KmLfq9F/U+5leor1C+Um+eE78pVGk6j?=
 =?us-ascii?Q?huV2tNTE3gkcqfLdkBmPoRXXmzMReMaEVt5OkFwpyzqO0irLTGXbRsIA8JIz?=
 =?us-ascii?Q?Z8KLJg4b8SLIfWvqKQWYRNTeGUdN8S6vfOilufjMpIqz84BcnUqmDK1+byzE?=
 =?us-ascii?Q?Lw1jhXJszsTMwmfwYOtjSILNzVjuZL72lmV4Z+fMZ63PpYId/Yep+uT4esab?=
 =?us-ascii?Q?x0mGTIPde2hR/gcVk0YjjRYs658ROgq4S074Zu3wUKK+SSq444Bv6yPWgNtX?=
 =?us-ascii?Q?pdxpdTLwkU0m7XrLopua5ifkAsOvBgtDOp9ynoncJalWWiMn21/fTUO+/KxG?=
 =?us-ascii?Q?emw3hLxNFNZABGXLIh2tqTGyBSo+T+zPy/xkqHYswAC9QorsCRCNSZ5BGbJ2?=
 =?us-ascii?Q?uEtHuGJMmUKCv1olYEsPcmmW7iAcWUOPr7ozgcs6WvVHb9bRbJGk/sxypOOm?=
 =?us-ascii?Q?uVsIE4419m6yn5NXwjKbiE/RMbTyynNLf7p2sX3OGJGCfAY2fvfkZsk9Qkyp?=
 =?us-ascii?Q?AcMO3ZITtyXWRoDx1Jg5YtTYyAH00fB0LsYvs9NSIuEkTNwFgJDjcPTpl6/g?=
 =?us-ascii?Q?bDLxRG5bhbH776NJc4ErLJMnp/sbfO/RM9vsgr/0MgeUMk+dcqIfz+bEq2P1?=
 =?us-ascii?Q?/HvNpo92KYp7rLezW3AsyV3dDIL4v58PeOsPcoRMWelSOyX4xaTncamZlS/r?=
 =?us-ascii?Q?gGulQVMbZSq8r6AX2WbEhqwsesTU94LSG/pL59EhMmAluvNiYjuqTw7C5qC2?=
 =?us-ascii?Q?gyEeJh/5xReX7O8g3YP6+uQYr9sXgVfh4ihVrmZJuEEq5u8WDhmYqhPB+3oy?=
 =?us-ascii?Q?3vZhGLZF4ulqmMf7Y2u1TwIX6Hp1HPkKAqO22zSmY1G8UWv2fO1xcqDhHlbk?=
 =?us-ascii?Q?Wfj0FnvHWgBL4QF1AtKplOIB4sbKoRjg+8yafjWZ/98210reHmjt99QCvCYI?=
 =?us-ascii?Q?POULQaxFwBqe6U8W3NIVKZCVBkFWlMF1iMe5Izj5HPaYE+Ms?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9030.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71cf0158-fcd6-4511-3113-08df576c5840
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 09:51:35.8372 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fhGxaBlcNOw76AVG9KcKQqAOFcjmLWpFIuKzVzE4JljIYXtsXsBeWJkoxsQxT+Me0tJNNoHyE5JkBcssAmhgFw==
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
> From: Richard Cheng <icheng@nvidia.com>
> Sent: Wednesday, December 9, 2026 12:43 PM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: jgg@ziepe.ca; Yishai Hadas <yishaih@nvidia.com>;
> sumit.semwal@linaro.org; kvm@vger.kernel.org;
> virtualization@lists.linux.dev; linux-media@vger.kernel.org; dri-
> devel@lists.freedesktop.org; linaro-mm-sig@lists.linaro.org; linux-
> cxl@vger.kernel.org
> Subject: Re: [PATCH v2 4/9] vfio/pci: Refuse ioeventfds at an unaligned B=
AR
> offset
>=20
> On Sun, Dec 06, 2026 at 06:08:38PM +0800, mhonap@nvidia.com wrote:
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > vfio_pci_ioeventfd() does not check that the offset is aligned to the
> > write size, so an ioeventfd can make an unaligned BAR access, which
> > vfio_pci_core_do_io_rw() never does. On arm64 an unaligned access to
> > Device memory raises an alignment fault.
> >
> > Refuse an unaligned offset with -EINVAL.
> >
> > Fixes: 30656177c408 ("vfio/pci: Add ioeventfd support")
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/vfio_pci_rdwr.c | 3 +++
> >  1 file changed, 3 insertions(+)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c
> > b/drivers/vfio/pci/vfio_pci_rdwr.c
> > index df8848087681..5cd033b78093 100644
> > --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> > +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> > @@ -414,6 +414,9 @@ int vfio_pci_ioeventfd(struct vfio_pci_core_device
> *vdev, loff_t offset,
> >  	if (bar > VFIO_PCI_BAR5_REGION_INDEX)
> >  		return -EINVAL;
> >
> > +	if (!IS_ALIGNED(pos, count))
> > +		return -EINVAL;
> > +
> >  	if (pos + count > pci_resource_len(pdev, bar))
> >  		return -EINVAL;
> >
> > --
> > 2.53.0
> >
> >
>=20
> So we can make sure arm64 alignment issue is good here, but I think this
> applies to all architecture and to I/O port BARs too.
> Where in the spec or any architecture says that unaligned ioeventfd that =
was
> accepted before should now gets -EINVAL ?

Not spec but based on sashiko review and vfio_pci_core_do_io_rw(), I see vf=
io
never makes an access wider than the alignment of its offset. It splits eac=
h read()
and write() into 8, 4, 2 and 1 byte accesses. The ioeventfd path was the on=
ly one
that could make an unaligned access, and this patch will put it under the s=
ame rule
for every architecture and BAR type.

I will update the commit message with more details.

Thanks,
Manish

>=20
> Best regards,
> Richard Cheng.
