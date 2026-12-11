Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F7E8606A687
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TDiD2E2p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E0FD113294;
	Fri, 11 Dec 2026 09:30:57 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012062.outbound.protection.outlook.com
 [40.93.195.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEFED11329A
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:30:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WM+DxloSTdGIW27oIjXdH7X9utegrkanM0IH1rJ43AvvdElQIFpPaly70jvvMeGlsfKTMLAmxMOWydW5yICvKoSUjleBjqTK9IZuKx1lnzgnY7i/n31zqFPdorbF1C3e7SnhflteNGCKjNrh2Yl2+eR8Fl+Kcq7CwyLIrBwHGBQzjsCNn6boiZGtNOS9CTAAna0G2GlSqcLjHojsp4ixDf9OJdukeTU02oKMoshIrnMOwP1DTVHLqOQxIMCNi4+mPCCazg2nJoND2BZBJxAQU4a8EyceaVMGgcoXNlPBVpHtuji0WoWm/wMuCh0h2S3Qnb1bxM80C4g0tZa2mfeQQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7pt3EEHjdce+LMXk4YRyO6lpIyZlUWYnEEx/Q9U2GtU=;
 b=Tobp4jKAuUyHo3F2uOq1lxrJWyrF7hBaBlFwXDxs+/pDRoMTSj6FHXd/P6/T5Yw0yG3Q1x/QL8xueCY2L8+avBv3Gyw1EgiaoLyegKYX/QiLZODwbHH2Fz8+nRO9+sOK1/pMkBNKqmkKimQENMTbozmoxS2UZiy7/vo83NazchM8yH/uP4iuvXdofrU8FbQqu6IbWjAmCB2Ryk1kLhBY4uQd2lSAblcXPaN+4CF99OXt6EWlYlCLZO10A41iCran2YIfVsbk5/IigjT9ewZs/uqIr9Pt3vEQXgmVAA59/5IfMOoQ41E2OhxwoS3Qm01tWwURFI/qyJG9i20WbFWzXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7pt3EEHjdce+LMXk4YRyO6lpIyZlUWYnEEx/Q9U2GtU=;
 b=TDiD2E2peoCWL1zkFODivVVY8hTi6Bu63tWrvkaOiEDetsMuDoYKFD6xxjXRTR9b0wzT5XDM0Y+m8+LeKV6+AGrdXNecpA3JEKXUtBMvmdHR6cKZYE+xP2N9lbVS3o3KfRQpdZ6+yI+WvMex9QsSHBraaq91iKRX/1v0wXuH0QAQPHtCo4BA0IDuIJIHaSFmYVYU3RUWFICINN2EdnQU2txzoljjWRkUw3wOUq53vQAhTn+IkNGRAwS+vI/rQlW9rNpjLUkjnn2YfbXkXjQ6u2UoLTbIVMff2U50NzjlLQq4q42wNBcumVKv3Mdhr1+ha0yrqwirSbNih8MB+AhLbw==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by BN7PPFDE2ACDA69.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6e6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 09:30:46 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 09:30:46 +0000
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
Subject: RE: [PATCH v2 5/9] vfio/pci: Pass the excluded range of
 vfio_pci_core_do_io_rw() as a range
Thread-Topic: [PATCH v2 5/9] vfio/pci: Pass the excluded range of
 vfio_pci_core_do_io_rw() as a range
Thread-Index: AQHdhX7cfQPUe/3Fm0SC2OFKSWoVQbdTjTCAgAQDg9A=
Date: Fri, 11 Dec 2026 09:30:46 +0000
Message-ID: <IA1PR12MB903059236E93BA971E5BE45FBD532@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-6-mhonap@nvidia.com>
 <20261208194117.421d5440@jic23-hlaptop>
In-Reply-To: <20261208194117.421d5440@jic23-hlaptop>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|BN7PPFDE2ACDA69:EE_
x-ms-office365-filtering-correlation-id: 745a1c1f-d328-4ed0-e0c8-08df57696f60
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|6133799003|56012099006|22082099003|18002099003|38070700021|261022105027099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003;
x-microsoft-antispam-message-info: akrF9rm82PH0n0JXoS+gWefLs95A0wFrvIwPf/TzHDkmKvRfqQpNQ55GL7TPS7Zepv8wTiilPmq7YSQIlNBKScU/ilvjYMII0KIeLIvwxwnu5jl6jqnTGTKkKuuKYkNQJuuROnrIISe2BT9mPdOec6alngEW/XbZ11BY4/XD/uOlwhG1nchL4VPwUTCZzjRltU0Ze1909Q5s6bL1ykwldXwNZDvIe/76rq6KnKFGdyZhmxkhazcGyLDKcfGDUcaw01uq3FOptDdMRuc3T9SDALhHpxK2Z3hnh9Vj9at9MkKexsuzgZyKkLU0uFcgo/HOTmjpJ7c37pOshFvkaj4ruQ+Nc7ZKE43j9ZqBfEr2d2T9bLI5zbyrHw2YY1PfX+E2UCBCzjwoAOXXgmV5Fe9HpAZT9RjMY92fo3cCxCr4gCyVS/iNTQmmlRxgrwsAa+UG6ELFXogu/JtCO+/QSLKdIbn2VrI0ymoPd9qI7ou99jO3FuXU0P70f1HOZ8rrcfAHI1V7eqx7nl/+Q+LTHIHTMkMnZH8z3PjYRIiXTSBlzJx9l52Uszxk4rXBxLxF34RP35xkuAAXjHRIYa2ZO4EWxamrtxYbAVI9CZjg95wJj3QfWxdA1uXOr5Q9tykFbGfciOMAJk+RBOJlq6w0T5xXwNe9nTOJE03EuUVAKjD8vTAbqHelG0sEknOKxBpKEkF/etnKqF8YxV1frS0/0rJY815uUZbGVhyXRIPC2WyKq3I=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB9030.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(56012099006)(22082099003)(18002099003)(38070700021)(261022105027099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?1MNmdXOk5k5s6SkxQc1Z6MIKxe21UpHZTLW55sWAl1PN/6M1XDnibTl/qs8V?=
 =?us-ascii?Q?HKWeR+ud5NCwNR9T75khQuBeuaWFd94Mj+zbpwsPRepK7ibquVML8tH85vMK?=
 =?us-ascii?Q?cffX93uRbaFh9PG+Dk0qajHjlFicJ9Uz2X+2jzZLftcjR5nb2DoK3aWkaldN?=
 =?us-ascii?Q?HOUmYs+c+FDAaiU2vO88cuRvY35N1RhgFNr7Kx3nbp5KtJwKCsfx0shVOawz?=
 =?us-ascii?Q?lhHK1KGX9+PA1Z6KfvL6eVT124qTykRWijYl8sigNrBUVyb/YtdXNfcyJVsv?=
 =?us-ascii?Q?IlqumGMMtjpBJDQq/I+vhOd5z2VmqXWvtPlS1mpWZAxbMbifwsePJOXEHiRd?=
 =?us-ascii?Q?nzh83K9gVffFMHCp3J5cLSWk6r2TW0ObUdflsanRbup/Xf5PZdKqR6ML9Hlh?=
 =?us-ascii?Q?v8ad36ib16jNDKR/2LIwkZ/kHQ6Q2jC7jD8PqGEDY9vLJ/jxEI4Qc6/asEcH?=
 =?us-ascii?Q?zWYrhBoQN0rOtjHmPQa8Fv3YECXoqW2x/rF1DEKDOLAqHWWoCMWXw37MgEH0?=
 =?us-ascii?Q?Rexmskps5h/KODsQnb0vwabQZl5gUlGpfo5u53pvpPDt9oiGo96weNqutdkF?=
 =?us-ascii?Q?3vlUylJ9fkOVWKX7V/5T16HFEgYcKqDfylKsGq/PN5b46OfQ5ZE8HOIrNqbG?=
 =?us-ascii?Q?G34fJdLgXyR1Uj9tOaU1Nl+iEFowGeHA5x0iTEmYitWzx3cjbk09X11voKS8?=
 =?us-ascii?Q?XgqZHJdQuPzoajQkynpp0CRbEaQVOg8KGgadjsJno2ALOMwqAsayLPPjaMlt?=
 =?us-ascii?Q?8mS+qKNI/PlBIik09Qny5mY5NNf8rZfcPRzSEkvsIja8l7/hmV9udnMIQi9f?=
 =?us-ascii?Q?IP/yb7WPXnPm2Q7/IAmOu3xKO91jUhM12unj0n8W7qU4WSVPLYhGc5mnvnPe?=
 =?us-ascii?Q?ykQbwdW5SaIbRoZkrUxajF765zaMxPx1tUV8x/WeyCVtYVTzUmhkGDDqq4XB?=
 =?us-ascii?Q?ljeXUgpCkUGu92mzQO0P7IIM66bK/JPWziJ9V3lEqwD8XEEU8TNkO++OKOU4?=
 =?us-ascii?Q?pCrgFZhCe3OkgbVQ3797QlTWh918w+nPb0igIivEOEC2V8CzC0t0+bVlLe8I?=
 =?us-ascii?Q?HS+RCkPzMqhqrZzcmMIjHaQHjqU5JLndz8QzomOCZSgcWiH4U6ol7Z1hPh4l?=
 =?us-ascii?Q?vR1FpQKkLAZSsGHrHKe+ce8WHQAjT27+fr5PigHsS61h3OMBBLjAg1W9sWgZ?=
 =?us-ascii?Q?YQfsy2a+pion21HzejQXjeaRsIqv6hxEkn9DABMWLPYJOPvHkeDvcxvGxELQ?=
 =?us-ascii?Q?FVn1lkslUJZ4hmheZkyjf2b/G8njqTT9gbytLSSxBTptPd/h/OoGxj6p1VD1?=
 =?us-ascii?Q?k44zhMT4yrAyPXKZGiwtYSJOsQYyMcIpdf7Ow49kj1ljAWa7I0l+eZ3afPvz?=
 =?us-ascii?Q?gFy8srJC+VZNWNPjh1LMuC2eYIM55qWkDpfnC/FHEsXN4q/OZOMwKMrrKojC?=
 =?us-ascii?Q?SMp1Pzth14U0ZlUthpdKjZjZRwYscfxmSCv3Jf67GUSijpIVUGnNKstpXfuI?=
 =?us-ascii?Q?LhVfGwgtFjpCnLW2TBq+Oa8tmoVPiPrb+uGH738XdJ6pVA6ukstlSASpeG1W?=
 =?us-ascii?Q?w8WiBGxaodzCnVTjxMc0kAuGLXKCXtk1e4K04Ofjv8fbP7YI1juCSTYAJKYK?=
 =?us-ascii?Q?zVmeAxTbq0U7sBuMOJWjB71ojNMQJFRGG+FE8TrDgX/QyKGuh2dzOdEuQOSP?=
 =?us-ascii?Q?bdTEGV/sH4662AX65AyPvgC5A5+6R3N5ms/+XiQfv/CwmIDh?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9030.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 745a1c1f-d328-4ed0-e0c8-08df57696f60
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 09:30:46.1503 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: s5aAsOWe6syZLdN47QPr9l9948wCrIaKoyB/20JCR+pkH6VC0qZtUEYGiwSD+83h+ra4aQ/1Mp50gNB+snAQvg==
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Jonathan Cameron <jic23@kernel.org>
> Sent: Wednesday, December 9, 2026 1:11 AM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: jgg@ziepe.ca; Yishai Hadas <yishaih@nvidia.com>;
> sumit.semwal@linaro.org; kvm@vger.kernel.org; virtualization@lists.linux.=
dev;
> linux-media@vger.kernel.org; dri-devel@lists.freedesktop.org; linaro-mm-
> sig@lists.linaro.org; linux-cxl@vger.kernel.org
> Subject: Re: [PATCH v2 5/9] vfio/pci: Pass the excluded range of
> vfio_pci_core_do_io_rw() as a range
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Sun, 6 Dec 2026 18:08:39 +0530
> <mhonap@nvidia.com> wrote:
>=20
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > A BAR of a CXL device can hold the HDM decoder registers as well as
> > the MSI-X table, so vfio_pci_core_do_io_rw() will need more than one
> > excluded range. Replace x_start and x_end with a struct range, or NULL
> > for none.
> Unless I'm missing something, without also parsing some indication of the=
re
> being potentially more than one range this gets us no where.
>=20
> I'd combine this with patch 7 that passes a list. Otherwise it creates ch=
urn for
> very little advantage.

I added this sequence of patch split as Alex suggested on v1:
https://lore.kernel.org/all/20261202161929.77d44151@shazbot.org/

Each of 5 to 7 is a non-functional change, and the code
after patch 8 is the same with either split.

Alex, do you want to keep these steps, or fold 5 into 7 as Jonathan
suggests?

>=20
> >
> > No functional change.
>=20
> There must be a blank line between last bit of text and tag blocks.
> Not having one breaks the heuristics various tools use to avoid deciding
> everything with a colon is a tag.
>=20

Sorry, I will fix this in v3.

> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
>=20
>=20

