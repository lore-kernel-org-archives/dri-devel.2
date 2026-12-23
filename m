Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB939606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 06:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CtuGHYox
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20B2510EBC8;
	Wed, 23 Dec 2026 06:50:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A4AB110E400;
 Wed, 23 Dec 2026 06:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798008641; x=1829544641;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=uyYLqZvLrFv8KNd1ntNpK5scPVAgYZV65TWM86cc770=;
 b=CtuGHYoxoP3vVqGCBUk7dtpP5+AmtO6GQ0ZmwS7zFuZ5+NzGbc5ny8WC
 kgNgvUIfizUHCy4PslfDohKB7wXenXhJA3J/ai88Uv8zCBo4namJ3kC3h
 7xEL8tgXe5ADiumf05gmm1BeyKRz+ZevMIX20LA1z1wY1cW2JZCPgu5A7
 nJx5ArAkXMFiGj72MG+DrqSFvsBFALZOSxL6cUA12ZNHOUmp7f9ZwknZX
 ixalVK9zZtRMsYmaeHxzGUcyYChP3PK8ShLwPivU4tCe6ZutzmCZ4EWkY
 62Afv4ggV6MsrqeRsTrIjObsGYK2tFs3hOTlrRwlySlatLRvMemO20qOF g==;
X-CSE-ConnectionGUID: wI2vcMfUQ4aeu38dLckoFQ==
X-CSE-MsgGUID: /il+QfAaSCOjs6KHUHQM8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7145861"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7145861"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 22:50:40 -0800
X-CSE-ConnectionGUID: KaLO6i/XRXqDLRLbXs0+mw==
X-CSE-MsgGUID: /flpWI9dSlWYAqkeAIxJJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19248212"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 22:50:40 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 22:50:39 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 22:50:39 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.31) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 22:50:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EpzOGpRK4qrnZFImIrC96DdOJHDjqWJ0sL+nnlYvLzR/BKqaq9+hbDSeKtXDca4KINorrTzNtUwI5wOOkmjgUPmGDLbk4HLnA7oREv+/aEEClO694+UuBzBLKsZVvCMFxRWqTj4Kk2Thv2IycX0vTSTjo7ur7qzSyjbvQmlBHyxUOFgdFBsGQybEeHK9WIATplLeO/Z27Gn3pf9Zc6aBgvkj8KSQVSdpSuGrPrM4Wb4aJZxVtMg39sRRmT+AsAwWIVa8e5pE/Qz26BevsTpRb92p3CqzqLbyfflM1HRLQQ9FgtOT+7nQSG77xBuWdeXN8UlYRZGB6v9DbpJWnjH2mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uyYLqZvLrFv8KNd1ntNpK5scPVAgYZV65TWM86cc770=;
 b=h0U+39DFMRjwk+0EB7UW/G3+UE4SzhUi2Xn7FanJ9MNyFJF1rRFVJlVRNYZPNUdwH6LcXNHZtUtrpKezruVNCifQcxg6zcw9AM80B3No4A2LBprZibmu5XNsJa/RmJ+VfXcGyrKOlghEe/1/br2xBr88FwXbeBP8LHKku+nB9wBbOk5fzBi3EUyW3Ljt4E0drL76y2Jlb4quU3xn8pGrGk6aw7xFHxXSMrnE9ij8LQM5dV9hW+h2lSLyEeJmfBKSmICsJYQc25zk4US3I2HOrpLam9DBz40juN6ZrLJpXjqBaFjJVwMgWVWFidyuthuppKVTl/4uSKsjif2//jHyrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by MN0PR11MB6136.namprd11.prod.outlook.com (2603:10b6:208:3c8::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 06:50:36 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 06:50:35 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v2 3/3] drm/i915/dp: Add UHBR13.5 to the source rates on
 display version 35+
Thread-Topic: [PATCH v2 3/3] drm/i915/dp: Add UHBR13.5 to the source rates on
 display version 35+
Thread-Index: AQHdkpSJq0zSJ5AAskuuU2PqAU/zH7dqCCAAgAAjRHA=
Date: Wed, 23 Dec 2026 06:50:35 +0000
Message-ID: <SJ0PR11MB5039C4B96D8E7CA4A582F11FBA27A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261223-uhbr13-v2-0-b75b5c02e0bf@intel.com>
 <20261223-uhbr13-v2-3-b75b5c02e0bf@intel.com>
 <sashiko-outbox-285498@kernel.org>
In-Reply-To: <sashiko-outbox-285498@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|MN0PR11MB6136:EE_
x-ms-office365-filtering-correlation-id: b66b7685-8436-4b4f-a661-08df60c10c30
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|261028144727099003|10067099003|261102123227099003|261021121427099003|261009223027099003|261026121527099003|261026140227099003|261022105027099003|6133799003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: qDX2/dGXR+8TANk7eJjZFTu4oDfnI23RcM/gKMToejJU1jfUcnki/5doZ5+qJYpihothzKarxmxldpyNGk14uh84VdjOIVQNzwdHYLQ3VfH1thVE0BImPIo81k5fMKgRDB5ej12rMbZGjOs35TY4bIFjm85rxVogh85OkCrrlRplMpTF8/FlsxWlglNhlJ1wvO4uFiBrPMxDYFMU50st/ay1Ae4BUW4jXlN6VrJk8eKUiLtXBSYVBke2Osm1QmV6WonCuFxB5qD1GiktXyDaNb9esKU7uYHfYhSPr0GtcMiuoPcYafzaS4D+ZR99TJCrqyMXCzoGS/hPyd8M7sIGoFnJDK9UkmxfdGOIhm3+VcqCl3BbSikpvNeOsV1hTFcpubt1+h+jIULktzMD+EjI6W8mZW3mfvTGPWPXr8szjZhyMCqLyyHSVXXffcEFNMD37eXlAB930E7X7ePmJSYoZKzL20C0TL6tr7bJda8huUjEv/QU+tNjTnh4j2Wn0S4Byh2sV1SiLPPBrQg8mEoI1YcZAptX9/vOEFe1zH+H/wrREXU2LGgoEuAeFn/9ZZpgoalWAX1Juv8Wb2twRdN1KFVViypkXBO6F+2YMKr5p+qMCf3+zIYjwbQXK/y+pXQ9zjYb2uol/+7AEy9rh3wFNIZJqbCmCMDyuyG0gNS3LNc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(261028144727099003)(10067099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026121527099003)(261026140227099003)(261022105027099003)(6133799003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?d4oAc5/1ybLgGBfMcv8FB6kzy6ebai0oXQYSZIyjzZDpvtrtMdzJKWJht9SG?=
 =?us-ascii?Q?dU4ZFx6rrprPlHLo3gf+ku4o3WoyL3ZG+IqWSNOqzJevMzhD/1nYNKk/DJbo?=
 =?us-ascii?Q?jUwSil/myh/DArFI5CRpQ0sdJcHtChjwhr0JGeFk+TrTmA4rK32weQoYJBAB?=
 =?us-ascii?Q?3LSnnhestpbPr7/SGzDhnVrraCvqXeoMy7p8NhgbcHUBrPwC2icYqkNkyBkN?=
 =?us-ascii?Q?KkgCP4nDggpI8D4Ciadn1uOfgf/ruMytGURoEcqwmXXbjb8rsNqVWFhtwDlV?=
 =?us-ascii?Q?+uiOT8S7eb+iyGpfyfuKbcywlz/+jc5eSCAHznNGU+jr5XVDi31ywuzQzues?=
 =?us-ascii?Q?1KguY1Gq5TfRW8087JFFgCn+G3mPQsRopDm6MYhPZJrEP4aa0tyFjwUgRoM+?=
 =?us-ascii?Q?YS0ZXGBMNwKC2xnKeAV8AnScTzWDTYjOr2gt+9MK49RjIQW8EuI1IijnPr+L?=
 =?us-ascii?Q?bQHAxNcjRQGELKaJvmf8Zg0N0PQ8cRYiZFBXimymd9Mhu8CW55LI6ppUY/8n?=
 =?us-ascii?Q?TqYZWsFDAB/cGz3vQwNXlOpF3gXO0qZTA7I2SAS/fQmK1Bwy+YjJGcOkf5nm?=
 =?us-ascii?Q?COcm8Cbx6YdYh5xHSFto4JFm3LWudC8015HdJp6gMRPYjalIddapiU0fL/jB?=
 =?us-ascii?Q?dHyZG1XIX0tvb2wOrcV098wyv1ZC9nVgo0gM62Gpz7YnF0nYlI2Fkqf9jQse?=
 =?us-ascii?Q?kYKP3MP1DDKmN3GVSZWWTVwaMga9Ek2KwUlEZ1zdtxDvCibt43xiW4dxuibe?=
 =?us-ascii?Q?hYKlFiFeY3vjtPMmAGnr+5TfTFSkjK5/lzGIpFjAcogpBMJ1nh5gakpcJU7K?=
 =?us-ascii?Q?s2jaed/0ohl0hb1Bgir4JO3hSrBOLOgPeJL1N/IpThpXBMmj1m/ABI/3xFxO?=
 =?us-ascii?Q?C/6Y5OpADfP3Skn7q4NbteXl3Rf4FCwOl8BbVyp1ohfRLMUkrHpG98im3p2K?=
 =?us-ascii?Q?PMHCb8KsHH0SqbFk+y4Fp4BRE84fXCRNq20nuUcd2FueZ40m2e11bCb0H8/2?=
 =?us-ascii?Q?gNBDPFrOe3kx1z2cXKKcx4BYetdZi/eidM5ZTEnhIJdv+CpdGxMjWB8CV1Zu?=
 =?us-ascii?Q?aCrQFLgvdBjumD7zm9zg8eqRAyzAvRBaH1bMExlSrcry6GEHTflqd+awUAUR?=
 =?us-ascii?Q?KxhOdUys6Rg1nbouscMeVnEbMj+NDUOKcS9wSHS9dpA7Ws4XKzUiAZdEH8Q9?=
 =?us-ascii?Q?CJN2zVcXznjCHwElWil7rFZ9jRw+ilG8AEKpMf0mDuUIQGb3V/zdGpS3j3SI?=
 =?us-ascii?Q?RoXnYx8F28fTHokSQz3PXwt68XCMMoXo41s7alzetmQ8TaPxft7EF+m3MObM?=
 =?us-ascii?Q?o5ysbBMD5lLJ+VdAFYdOnlJgmH/MwMeT5jHJGZbGx0vYmQRcH45okYOsYWRx?=
 =?us-ascii?Q?gSB71sFhYjrg+m/n4CbZqdNf0koZPYbHWA3/VytVCztgon1Rh281apG81hQc?=
 =?us-ascii?Q?V1IF5NDxi/8XHa9q3EP79h+2WCCd88+9NjXsv2ATOfAg9QMvQBzGO7lDIGdz?=
 =?us-ascii?Q?t/d8LmacR88WcAsOycrwBLV87DbrNQGZWdUC5MM6J4D2xDqIGgmLF0nbS2sd?=
 =?us-ascii?Q?qpRFLQJGBy5wjvFSQAErWSzzD2mRJg2F9ssXB+NRfiO+XaGVFUg6Atc/3+75?=
 =?us-ascii?Q?KvQh1pNrwluz0g6Szzm5+snlsyrym+IyBrTX60ptzth1Wf8RMWv5HBduVWwE?=
 =?us-ascii?Q?VoEkSszHLf37BA6HAri5Cgn6CfiLfVRANXaOz98rvlOmicwD4Pgt5SvnIxND?=
 =?us-ascii?Q?ANvD/MTYZA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: IKiruWBI+zi5kvVkWTTWhBzKtJH7yB8MGHtLJARM3Lff/7DuhZFOV9P1nXsAiTFhV9X46FADgq1qoSsarf8d0SaXZ+QxF4IZjZcraN9Y8ntqNkp5lgR84aeD77Z1fYFMvXZ1zePLxnvS+4xcy5LHREWaDs3E3Wnesjy3XcQVWouf2TiqSQVSKiOilgBC6ze7mqyZIw87oYZoslYroOyh/nNMQjsvEgRBHsC0AFGMPqpPWmk8mO+vj5M9zJd0JuIpS+hu0vJXlkVQ82WrpJdelLI1UbliZ0UX/MrVT2YPcWnVzU5984rgtyTPkMOqfhbCeXfWrAN0zgr3rN3TwKwAbQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b66b7685-8436-4b4f-a661-08df60c10c30
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 06:50:35.8870 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /UguwdLg61ZNRKklrkgNIqlhqQclXB77ULMUdNxMTVtyesz8ng+BzQ1YG0DNP1eZP71R0sbiAB4HfveAMR+R7A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB6136
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
> Sent: Wednesday, December 23, 2026 10:03 AM
> To: Murthy, Arun R <arun.r.murthy@intel.com>; intel-gfx@lists.freedesktop=
.org;
> intel-xe@lists.freedesktop.org; dri-devel@lists.freedesktop.org
> Subject: Re: [PATCH v2 3/3] drm/i915/dp: Add UHBR13.5 to the source rates=
 on
> display version 35+
>=20
> Thank you for your contribution! Sashiko AI review found 2 potential issu=
es to
> consider:
> - [Medium] drm/i915/dp: intel_dp_set_source_rates() exposes UHBR13.5 on
>   LT PHY eDP
> - [Medium] drm/i915/dp: UHBR13.5 TBT-alt reset hits
>   intel_mtl_tbt_clock_select()
> --
>=20
> commit 6f9d15ac292f15105755fed304bfa3bdaa7a83ed
> Author: Arun R Murthy <arun.r.murthy@intel.com>
>=20
> drm/i915/dp: Add UHBR13.5 to the source rates on display version 35+
>=20
> This commit adds a xe3p_rates array including UHBR13.5 (1350000 kHz) to
> intel_dp_set_source_rates() and selects it for display version 35 and lat=
er.
>=20
> > diff --git a/drivers/gpu/drm/i915/display/intel_dp.c
> > b/drivers/gpu/drm/i915/display/intel_dp.c
> > index e144b567e6af0..5ba582b28638f 100644
> > --- a/drivers/gpu/drm/i915/display/intel_dp.c
> > +++ b/drivers/gpu/drm/i915/display/intel_dp.c
>=20
> [ ... ]
>=20
> > @@ -602,7 +606,11 @@ intel_dp_set_source_rates(struct intel_dp *intel_d=
p)
> >  	drm_WARN_ON(display->drm,
> >  		    intel_dp->source_rates || intel_dp->num_source_rates);
> >
> > -	if (DISPLAY_VER(display) >=3D 14) {
> > +	if (DISPLAY_VER(display) >=3D 35) {
> > +		source_rates =3D xe3p_rates;
> > +		size =3D ARRAY_SIZE(xe3p_rates);
> > +		max_rate =3D mtl_max_source_rate(intel_dp);
> > +	} else if (DISPLAY_VER(display) >=3D 14) {
>=20
> [Severity: Medium]
> Does this expose 1350000 kHz on LT PHY eDP ports where the PLL table stop=
s at
> 810000 kHz?
>=20
Behaviour should be the same with UHBR10 and UHBR20. Will handle this exist=
ing issue in a new patch to limit HBR3 on eDP.

> mtl_max_source_rate() only caps C10 PHY and Wildcat Lake, so on display
> version 35+ it returns 2000000 kHz even for eDP.  If an eDP panel adverti=
ses
> UHBR13.5 via DPCD without a VBT rate cap, intel_lt_phy_pll_calc_state() f=
ails
> modeset with -EINVAL because xe3plpd_lt_edp_tables[] ends at 810000 kHz.
>=20
> Should mtl_max_source_rate() cap LT PHY eDP to 810000 kHz, or should
> xe3plpd_lt_edp_tables[] include UHBR entries if the hardware supports the=
m?
>=20
> [Severity: Medium]
> As reported by Kandpal, Suraj on v1 [1], can exposing 1350000 kHz on Type=
-C
> ports hit MISSING_CASE(1350000) in intel_mtl_tbt_clock_select()?
>=20
Should be addressed as part of the next series where the cached rates are d=
ropped on any reset/link status change.

Thanks and Regards,
Arun R Murthy
--------------------

> If a DP-alt display running at UHBR13.5 is unplugged while the CRTC stays
> active, intel_tc_port_link_reset_work() -> reset_link_commit() triggers a
> modeset with 1350000 still in crtc_state->port_clock while tc_phy_connect=
()
> falls back to TC_PORT_TBT_ALT.
>=20
> intel_ddi_pre_pll_enable() then selects DPLL_ID_ICL_TBTPLL and
> intel_mtl_tbt_clock_select() has no case for 1350000, so it warns and fal=
ls back
> to XELPDP_DDI_CLOCK_SELECT_TBT_162.  Post-commit verification in
> intel_pipe_config_compare() then fails on the port_clock mismatch.
>=20
> [1]
> https://lore.kernel.org/r/DS4PPFE901A304FA3BA7439BF2C2091C3E1E35D2@D
> S4PPFE901A304F.namprd11.prod.outlook.com
>=20
> --
> Sashiko AI review * https://sashiko.dev/#/patchset/20261223-uhbr13-v2-0-
> b75b5c02e0bf@intel.com?part=3D3
