Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429A4606A334
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=t2Fnd0q8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0F4510E9DF;
	Wed,  2 Dec 2026 12:07:40 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010049.outbound.protection.outlook.com [52.101.46.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A31610E1BE
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 12:07:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QL/DOjiOZq4jKI9jiwnHNdPiIENTa28RxksAGtqZ9QjfVVXGJa3r54lvHfj9AMyY0jziQ/IjlmvzljI5tVBvjvhkHZdTQ0A3hDi4l9Hlw+c0NV52PxN1r4hiIsSalxjw13Xd/VeAVUjN5FdhNHOPOIJhZ6MpStJ1mbfgZk3OzSecuo6V0BbnG5kQF494FRF3QVkPpvVIUq1b4VLLdzTDMMqePTIITrV+SjoAKWHcgF1PVGg9aqedlwYwrbr7ZijSmGGsgoROFpg9prh0Wz9PiBKSS4FlOuE/q9U4ugEm//N4CWzC2N2aC9gAh3xUiIs6BXlLSvPLMTT8IDTUH54ZcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xxo1zop7o7/jKm45SHrEByJHqJm3koAiu9nhXE67dqE=;
 b=RAxJvMYb/QkjazJum+OBTpUTTVkmEQaJhBx63TE3tJ1zkMO6cPiK2GS8l9zed7ezE1kHKY5/LmbJR6JB/9gdirJd8Y8n3U9x+/iGEgRurM+kRw+fF5CHXDDuot1Yzrn7F2UbgYsYVjvmoBFPssUWw4k8yH6GUYopgPLcEK42FS///D+vdX4W9O9F02dD271WHwN1ypx8ZbbiKmcA4TynEFy9qKhpc/y5N16ltW9VIvbU7cstKIT0gf+CWqHLeOPPcWkfWYq5K1nH49pKQ6UaWYYb6ZqsHlaKnYbuCdD/BxU8Ll7sswY8c7AGnZEb8Ed193Zhcv6YK+Ct/qyC9W1fxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xxo1zop7o7/jKm45SHrEByJHqJm3koAiu9nhXE67dqE=;
 b=t2Fnd0q8JzANIdvWp3I2ocaGUqIqqVEZFsUYlO3qfR86vZgtLZMRj7ldIUSvrJ0oyEZgaHtPsppRs/hNXL6o8HDE/cpS6lZE0avfWP1AJOv1NY7PGbiBX3V023BnNEcO4awLs9LSpDV4CtyMFLgNfSXzWnavGbZKnR6EeRIvfTbpTipyUNAR1JLx+uATXgV1fSFFJsLcUutQHo3WtDTZDMXPMwf02H4cm3H/KSksG3Gpx4vHDtoro23PS3qqgiNuqxf6Uo74brmGGJE0weXW0GhvlhyS/lNH68eErvAbJa8Off52rS0jP9O/v67AtNIIsAzXV6GdWAycgsMD2P7c5w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SAEPR12MB181460.namprd12.prod.outlook.com (2603:10b6:802:200::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:07:31 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:07:31 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Subject: [PATCH v2 0/7] gpu: nova-core: gsp: add r000 load+exec handlers
Date: Wed, 02 Dec 2026 21:06:32 +0900
Message-Id: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNwQ6CMBAFf4Xs2Zq2IAVO/ofh0C5F1mhrWmw0p
 P8u4NHjJPPmLRBtIBuhKxYINlEk71aQhwJw0u5qGQ0rg+SyFqLkbNR39I7pASuJZaNkK2CVn8G
 O9N5Dl/7H8WVuFudtvRkTxdmHz/6UxOb9RZNgnKFpq7FR5lSr6uwSDaSP6B/Q55y/mUJJ2K8AA
 AA=
X-Change-ID: 20261130-falcon-adc42c387291
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TYCP286CA0169.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c6::12) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SAEPR12MB181460:EE_
X-MS-Office365-Filtering-Correlation-Id: e6d01e02-84da-4b9c-b465-08df506cd738
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|366016|23010399003|1800799024|261102123227099003|10067099003|56012099006|11063799006|261021121427099003|261009223027099003|261022105027099003|261022075727099003|261022115727099003|261026121527099003|261028144727099003|261021123027099003|261026140227099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: S4DFeJEgJnpQEW5qLniEyEW/sXvBJGJH/A5k47mrptopkcmRl4CoefBJwNi7TPaIu8AabFatVOg7sE/Qyan17WTt4wvunesPWhDMQw6qErm61pUwHy0OVzq1OlqU+ajordegdXpGt7ghXXfAEBpJ7vLq23bg1Of9scbtN9fdsMXFKbghXhN64dgpICM4UcRpQGwuCThFuxKUf7YToS+eK2ufuOSsOTiiVtk0OEbUP9i7OskgQgiyA7dGl1kDQbEFf/xYKOwgQF3ErkZqw54ktw4eAsW0xgiePOWd4dZxwLMv+Q0m3F3lhglLlopRBkz7rJFp/P8cs+eijdj6iqneXNQoYJjLWtqD/xomEVE/ubqkAjEvG/QdS7fIWYopiG1NX6RlbUOMqdijU57waH1PjPxTuBP+hQ3IfjBAN4KdHrjqMexMFCuD+Hi0qPGovC2lEY9wM+7AGarwHDSG1nKqmcYkqr3J2QV9WjDz5qrGHvke3ghAtUR0aZ5bl4dgRh9gzvUCiX+JUTFINoGzc5mzkkfttLrkJ3Cfwpgi8YZffG/b+s6VO9xiACz8wkP4+KgGq1Tccki9NckOiezIZi/lmYgY6BKf8GsX+JdJ0g01zQdlg59OhNuRk/s37HgacntcHfH66sFjY3KJNGACBqJMS7SxdczI9Vt41O78yQTu9qY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(366016)(23010399003)(1800799024)(261102123227099003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261009223027099003)(261022105027099003)(261022075727099003)(261022115727099003)(261026121527099003)(261028144727099003)(261021123027099003)(261026140227099003)(18002099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?czg5NTUzZ0wrWXpzd2xjZTdJcWJjbnFsRHVYWVBZTXlZUURKY1ZoQk96MUNs?=
 =?utf-8?B?YmxEWk8rR01GTE1rY0xZMEJycFhpeC92SFg0b080YkZGbWZKOFBCelBMb3Qz?=
 =?utf-8?B?YlF4UjRCeGJZckFaQkhOL01LTjcreGxYS0p3Ylh1dkZIMUxXVnZTcXN0K2U3?=
 =?utf-8?B?Q01KSXB6MkdZZVZaMXJIdTBZZ1ZQeGRtZnBTYmh6RHNIVWlPK2RKalBHTEJ4?=
 =?utf-8?B?dm84a2duRG9Mc3doVTNjSzFtdnQwRzhwS0RjYmlkQllBNzZRSmNpTTk1dlpP?=
 =?utf-8?B?Q3BHN3I1ZXRBa2tkc3V0blhSc1ZscEo4dDJFM1h6cU54QkhvQUhyN1Rydlpj?=
 =?utf-8?B?TW51NkZDWEVwdGl5VW1VeXAxUlEraUN0VHdob0Nja3B6empuM3NWNGFLd0JW?=
 =?utf-8?B?SHBXazdwZjZRRmh1a2xiNys2TkliOFAzZ1JlQnBkTGw5eDFDTzVMVThmNnhp?=
 =?utf-8?B?cEN2VjFzblEwUlNtK0Z5ZzU2MDJjamx1WmJKZCtFakNObmtDOWxXSnZSYjND?=
 =?utf-8?B?b1p2eHROQ3QzUnZOa3kvaUt0ek41UnI5aExkMHRub2ZBNnlFb3ZtQUlBT1dG?=
 =?utf-8?B?VGY1UFlidkxkU1BDOUFEYkR2TDI5R2VYcFhXYVdKRldFTUNUQkJPVTkyTUtZ?=
 =?utf-8?B?WEV4TEh5dGJGb2YrRE1EQzZwaFRXQ2ZiNHlFRjJOV0RCaDFCYTdWS2hsUWxF?=
 =?utf-8?B?SXdBRUNvZVU2ZmVCSHRQOWtSdk5iaTBzeFpSY3plQnd6Z3p3ZEZObWhFenRZ?=
 =?utf-8?B?TkNZQzR3amZHVHhLekN3QnFITnRUQ2FtY2ZCUGhQR1ViUGlSUWZ5dkNlYUdv?=
 =?utf-8?B?SHFLTUYzVzIvMTd3OWlpS3MyZVJuUmc1WHhKdGpIR0lHOW9OV0NGWHJxSEpy?=
 =?utf-8?B?T0xlTzJ5Sk9QRnRmR3lqamNIc25QWkh3OUVlUU9ZTmp4N1hsUmw4MGpIYmo3?=
 =?utf-8?B?TTc5bnBoS1l5NU1ldXVTLzdxOUZQcWVBVHlWVUk5V2p1MC9NczBSSmREa2ly?=
 =?utf-8?B?M3RqeW9kMHlsTDQ4dnFQejdheUdIWGkvN3VRUWFZamV1djJhTXhVcEI0aTU4?=
 =?utf-8?B?L3FtSVdnMmNhQ1hVbWp5d3ZsNklwYU9WZ0sxWU41Tnl6OG9teWd0QkgzUXZH?=
 =?utf-8?B?MUt4eXVwZnJHYm1lcEZUWVFTN2ZiekFrbVkxSGxpdHd2NEhpNlpaclZqZC9j?=
 =?utf-8?B?bWdVREdqdDBuTFpOSDdJTWtDOU11VHg0cURjbXFKTitNemxnc1BKT0ZzYjZT?=
 =?utf-8?B?c3lxRUxBQzk1MTRZNGUzeTdLYUtoNVhZOGhwajdYWFFVYVFaQjFXTDlPM0dC?=
 =?utf-8?B?enQ5WHJWd21DWUQ0N09oTHdjZDZTcnUxWEFnbHdtUnhMeWZBbFltTzRQOGxj?=
 =?utf-8?B?ZjlTT1VFOHljUXdWYUM3RHJZRGU4MVlNTWxtTVA1cXlBWXdmQ3laQk5DY2dN?=
 =?utf-8?B?ZEQ5aHhIbHlIMHcvbExyTmNiOXZTN0RNZ1dEVUh5dkV2dEtRdkh0QmMvNmRa?=
 =?utf-8?B?RHhISk9vS1pNYjRSYTY3UzZ2MktyeG1xSTdQbHg5ajRtWmx2RmVoZzJhVXZv?=
 =?utf-8?B?NVBYUFlTSXl1QmEwVUY4aE44ZllPbng3LzdKVG5QVFc5S2NuV01reHZYSk5r?=
 =?utf-8?B?cXNiRnZDWjhOamFPQ1pkMVYzTjh3dnVVWUFFM1pOaElrYVMvaHNwZU1iWFZF?=
 =?utf-8?B?YjlrZTFTRWE1djFPUklGU29JRVk0YkFSZ1JTR1VLR21ZMG9EMVcxcmE5akZO?=
 =?utf-8?B?UGRPckFLTTJGNWs1ZE0xK0d2dXJXYzZKL3BLVHdsTC9wRDZvZy9HUDB4czUr?=
 =?utf-8?B?am9zbGFGSndZZVAzVHJlRlR5cjNVQkFYK1Fnb3BkY1Fmc2hSZzk0Z0xIa1h2?=
 =?utf-8?B?TWFVam9WYnRmVDgva2ZzR0dXU1cwRWxoWGRodFIvTUZtb2pwaXZqZS9OQVQ0?=
 =?utf-8?B?VUxqc3YzMW1mbkhkNE9FTU0yWnllOXNJR2FlYVN3ZlhVVXJOTG9BenRlc1E3?=
 =?utf-8?B?MDUzOWV2RDMrdU5aSm5XSHBLNjYzR2Vjd3hYdlZ0bElFVHJ1emdtQWluS05G?=
 =?utf-8?B?dWZWVll6dTVGYktmMTJFa2V1MUxFSXFodDRRRUdLRmpzK1M3T0dZZGxYMm1t?=
 =?utf-8?B?VUt4ZUNVQkVvWEdORGhGWEFqM3FsMTFnanZuaElsWWRoNi9PNmQrbXFZbUNQ?=
 =?utf-8?B?bXpmRGpVdjZwazFyZEoyQmVaeGkvMlh3Rmh0eUhDalFyajk5N2M0NlNRei8r?=
 =?utf-8?B?bWNzWm5nRzBmTEJXeXRHNEZxNGluS1g1eGdpaExQV2JCVWx5U3VZeVI0ZFh6?=
 =?utf-8?B?TlMrWE9OamdiT0s3ajdCRXR4SXZSNEdDSVFwNVdlTGw3cmNxdEJ5cHVTQ2xT?=
 =?utf-8?Q?Fmb0FBF6eXTHDVIRIgLNX5es/a6aKr2uB/r+x5aG8elOX?=
X-MS-Exchange-AntiSpam-MessageData-1: 8Tv7qZ8gMttl4w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6d01e02-84da-4b9c-b465-08df506cd738
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:07:31.1284 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gvtDLy6baj4Pw2KW6HrfwlUD7eS+XAWQfptaYEwj3eYJKYvyCKJcEk8y76GAmIBUbdUdC7tJxtRtUbmVdLn2qQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAEPR12MB181460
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patches 1-7 from v1 (the falcon `load`/`boot` rework and `zerocopy`
prep) were applied to drm-rust-next, so v2 only has the remaining r000
load+exec handler patches based on John's series [1]. 

This is based on drm-rust-next.

[1]: https://lore.kernel.org/20261120044704.165223-1-jhubbard@nvidia.com

John's cover letter, trimmed to what still applies:
> This series adds the code that runs a falcon binary on behalf of the
> r000 GSP-RM during boot. It is the next part of the r000 GSP firmware
> series [2], which moves nova-core onto the GSP firmware of the r615 and
> later releases. The patches do not depend on the switch to r000, so they
> are posted on their own, in order to make the rest of that series
> smaller. With these applied, the driver still boots the r570 firmware.
>
> Some background (perhaps a refresher for some readers): the GSP falcon
> has two cores, a falcon core and a RISC-V core, and only one of the two
> is active at a time. GSP-RM runs on the RISC-V core.
>
> During boot, the r000 GSP-RM requires a binary to run on the falcon
> core. GSP-RM raises a load-and-execute event and suspends the RISC-V
> core. The driver then resets the GSP falcon, loads and runs the binary,
> and resumes GSP-RM. There are two such events:
>
> * On GA102 and later, the binary is a Heavy-Secured (HS) binary that
>   GSP-RM has placed in the framebuffer.
>
> * On Turing and GA100, the binary is an image that the generic falcon
>   bootloader loads. The event carries a descriptor of the image.
>
> The series adds a handler for each of the two events, and a dispatcher
> that selects the handler from the command ID of an event. The handlers
> share steps with code that the driver already has, so the series first
> factors those steps out:
>
> * the wait for the GSP suspend, out of the shutdown path
> * the core resume, out of the CPU sequencer
>
> The only change in what the driver does with the r570 firmware is a
> slight change in the appearance of two error messages (mentioned below).
>
> Changes since v3 of the r000 series. The two handlers and the dispatcher
> come from v3 patches 15, 17 and 18:
>
> * GSP-RM is now resumed with the core resume of the CPU sequencer.
>
> * Typesafe handler code: a handler receives its decoded parameters, and
>   the dispatcher decodes the payload of the event, instead of using two
>   raw byte slices to describe the payload.
>
> * The selection of the BAR2 engine ID is now introduced in a separate,
>   small patch.
>
> * Fixed two error messages in GSP-RM resume.
>
> An LLM coding assistant (Claude Code) helped write every patch, and
> drafted the commit messages and this letter, all of which I've edited by
> hand afterwards.
>
> [2] https://lore.kernel.org/all/20260918010719.1176945-1-jhubbard@nvidia.com/

Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
Changes since boot-rework2 v2 and John's v1 [1]:
- Merge the two series into one (Alex)
- Add a comment on V2-only bootloader-loaded FWSEC in patch #3 (Alex)
- Add patch #7, which derives the `zerocopy` traits for
  `BootloaderDmemDescV2`
- Drop John's 1/9 (in drm-rust-next as 002b9422b314) and 3/9 (patch #1
  programs BROM and BOOTVEC in `boot`)
- Rework John's patches on top of patches #1-#6
- Link to boot-rework2 v2: https://patch.msgid.link/20261129-boot-rework2-v2-0-622f3560e18a@nvidia.com

---
Changes in v2:
- Drop patches #1-#7, applied to drm-rust-next
- Rebase on drm-rust-next
- Leave out the module doc until patch #5 adds it (Alex)
- Always write `Bar2Fn0` on dma cfg reg (Alex)
- Load the generic bootloader in place instead of passing it in (Alex)
- Return `EIO` without resuming GSP-RM when `MAILBOX0` is non-zero (Alex)
- Link to v1: https://patch.msgid.link/20261130-falcon-v1-0-cb94f87b5674@nvidia.com

---
John Hubbard (7):
      gpu: nova-core: falcon: factor out the wait for the GSP suspend
      gpu: nova-core: gsp: factor out the core resume
      gpu: nova-core: gsp: fix resume_gsp_rm()'s error messages
      gpu: nova-core: falcon: select the BAR2 engine ID for DMA transfers
      gpu: nova-core: gsp: add the r000 load-and-execute HS binary handler
      gpu: nova-core: gsp: add the r000 load-and-execute bootloader handler
      gpu: nova-core: gsp: add the load-and-execute event dispatcher

 drivers/gpu/nova-core/falcon.rs                  |  15 +-
 drivers/gpu/nova-core/falcon/gsp.rs              |  15 +
 drivers/gpu/nova-core/firmware/gen_bootloader.rs |   2 +-
 drivers/gpu/nova-core/gsp.rs                     |   1 +
 drivers/gpu/nova-core/gsp/boot.rs                |   8 +-
 drivers/gpu/nova-core/gsp/load_exec.rs           | 511 +++++++++++++++++++++++
 drivers/gpu/nova-core/gsp/sequencer.rs           |  42 +-
 drivers/gpu/nova-core/regs.rs                    |   2 +
 drivers/gpu/nova-core/sbuffer.rs                 |   1 -
 9 files changed, 553 insertions(+), 44 deletions(-)
---
base-commit: 73a8f8366b2389c2506959ab3e408c3c5161ac1a
change-id: 20261130-falcon-adc42c387291

Best regards,
--  
Eliot Courtney <ecourtney@nvidia.com>

