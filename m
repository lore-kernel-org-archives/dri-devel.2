Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875D5606A68F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JSvXjKO9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F342010EDE9;
	Mon, 28 Dec 2026 11:30:33 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011070.outbound.protection.outlook.com [52.101.52.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 368C610EDE9
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:30:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jQ20h+BpWR8LtA6RS1qv8TSrHW6sRsIjNwK2anUuCn4EJS3DxJUq2CwzB8W3zIyzoNUR6B8oLb+8s/vRv9SXckY7sy9dk4+EBAmQC39SPoueFRLe6y65yCWs27f8GHR444fDjR9X1IgLnn7luy91pQzAv+dzds7Ww9XKkuA3qzOwIIXhPlhflYN5TuS5KrnQ7lP5IDWuiE6c8rTvrLUpo/GnB2vvFsJ/HRCFtx9tjE8pzOhH0L/7y2xg7/sSBhOtZ+vABdyiU+yOX/g4SWBGYCiEdQsYcGONNOvUuYZeY8q30Qe5eZA7iklmgkZQwvyBpN/bJawoqvHptu43I1/Pvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3J8A7fxfTiQVu9ibWNmCN6cWZwvV5L0wkPnqj8BfMlA=;
 b=FjZVv+sFinjugrx4s83KkSmaQtEhAtRe2g96383wwSZnWtJKtWTEfO4ft6qD8yWHwPCUJHJhjF/ePvcaAAID57fN80aI65PwG8GojNi5vFJef6otnP+A/L1rcJ4Uzj0ax1UkRWoa7IE9n/Jd/fB5h1ppXgTJyrIx0rrfrdg3nxFdhu8jrbKrI38XyML1S9LoNq7SeB9f3kw9ew56vXM94dVhhFiAs34TJ/JJaruBA6lbAxGTqrA+dlway1iTiZL4wmtxWtIRX099J3/U3T28oIwu8uvKvHY0IbDhHUBb6cT3y9IJ/Dr9cswWNEzbDhKYqqVqvFICRltsf65gmvAT9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3J8A7fxfTiQVu9ibWNmCN6cWZwvV5L0wkPnqj8BfMlA=;
 b=JSvXjKO9TlQhkcVQwHwiIBR3P46oGGchrw1bJkDTPCri2aLVNCi40Y2bWVFWM+cLwloxJt+agF0/BOWtd5ZDTWJ1N1qm0bK61qyKoZv8vPHPh+q8oka4tUWjiIyTJubE9UD9q8YTwEn6v5mvUsKg5HqUQ8kSCCQtz1scePHyJpYsYI6G1EY4KiFQxcrBkNTl0AwsRPeo8CK2JyjMyoAR6+n7DCberCKHLMeVKCWhv1hM8rQvp5sEOIyp4c/XLtFKjjf9ol8EEDr1QkLynuR+EzKJHUEEtSVHmasK3bghUobxmSDi5vbmsTKyJuM/JSeiB5ncRqrRjsLiVm2C9bukIg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS0PR12MB6487.namprd12.prod.outlook.com (2603:10b6:8:c4::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 11:30:20 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 11:30:19 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 20:30:16 +0900
Message-Id: <DNWBY38SXMDD.VGUQMA9USM2U@nvidia.com>
Cc: <dakr@kernel.org>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <markus.probst@posteo.de>,
 <jhubbard@nvidia.com>, <apopple@nvidia.com>, <joelagnelf@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, <xinmengs@nvidia.com>
Subject: Re: [PATCH v8 01/32] gpu: nova-core: gsp: pass boot context through
 setup helpers
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Alok Kumar" <alkumar@nvidia.com>
References: <cover.1797530386.git.alkumar@nvidia.com>
 <030bd79bd013505057c3a4a4cec27c8ebcb04af5.1797530386.git.alkumar@nvidia.com>
In-Reply-To: <030bd79bd013505057c3a4a4cec27c8ebcb04af5.1797530386.git.alkumar@nvidia.com>
X-ClientProxiedBy: TY4P286CA0085.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:369::7) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS0PR12MB6487:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e9845bb-57b3-485c-cfbf-08df64d5f3e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|261223233116899003|23010399003|366016|1800799024|11063799006|4143699003|56012099006|18002099003|22082099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: O8a4zN+vz6WbsWahEr78QcA1JgstV6gx7Zetb7HEUHrLQgPY+5hBpJMRHwEiLLBAenIDg++p8ldPU+Jpfz+GJphA3LJ+zZFA9lEheCxqmUscnIxV/wBBphaxR+Ia8PZLAS7bFZputa+I9arP+3PyQKi8dBxZybYhB2SYMeb0N9SMMAFBsYBSfVrUh+ZC16XxbYeibFBTxRoyoiKet901uDf54PkQyWoNsM+oC3kMa0/6a2SNFZ+86vBJJrEgogBFojdbiLjPLv9zTwpBb3sqracsts6ySpBFimx1tSNhnrj5xMEr3t7e1ixE/yfTKp79pwSrJBB186fr2lrs2Rqm0d32VFNBhpcrhrR5DHNLj2GUW4dOY8RwRWkbvnaPwoqx8ofhIYFySVD2+2K1LQP3P7ga1nVvQI9ko/ac5orGxgLYsxYBnv7M3P35xMsVgddbVDIjJTAU4MSJYWP9kw+duItFUKAYUKL3v5fC/cEC6lK1ax5WbMYATf+0Z7IzeImcInVZNWGNU+pn1XaWILkIg7UHrA/MR5VQfkTYWPWfXaCDdEtVhroMu3QoNxSP9JuvQ3qIeBGEKL9RhrOsrHpmS/xs2EV7CIf062twqr5UU/3cr1rmlIidZaEIFE23VMuHajASE7DoyiuwmzyLbGvV44dyLNdMdZ3hB05vb0ZBKnk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(261223233116899003)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c1EyeWEvdWkvNEt2dmgyQ1l2RHVGbnpGM0ZQcGpPbG5yUnQzYTdoSlloaEg1?=
 =?utf-8?B?NUIwbUdBUWVaT01ESWNncmhaR0l6d1BaMjlvTnNQbUNjVHd4emFvcVJzeWh4?=
 =?utf-8?B?b00vRlhHbnJweFdaT1dDQnIvdmVwK2RLN0hBRVROZ3NMY09nQ1h2MFZLUGJ0?=
 =?utf-8?B?NDhFZHYrUnNrUGFzZG9jWW1KVFpobzRSOVlnS2tBY1VBZGoxYXVjK2FyS1A5?=
 =?utf-8?B?bHM0TG1aOUhUY0hlZ3hNb2p3ZjhUMURTVm9xSVdUcG1vbFBPa0EzV1MxbjRE?=
 =?utf-8?B?TVMxcXVKSlpjWFIvZ3JScTFxWkhmdlY0bWtZYU0rMmpZRTZPcnNVY1kzeG8w?=
 =?utf-8?B?a3VKT2xXU1p0aTNsWG81cnM1eWVXQnRhZ3diYUlMVHArZ05DaDNwYW1sbmtF?=
 =?utf-8?B?ZGU2N1ZGV3JEWHhmWVpGdjlJb3BRS1h6Vys0dThoRVhCd2hxWkhLbmorbUNQ?=
 =?utf-8?B?SVMvUFYxeXRtRzdsUWc4bXNxcTlqUkdSaVZqOWtjaUtUcDF4bkY4M3FKb0lB?=
 =?utf-8?B?OGc3ZDJMcUdzRWFPRzdzdXY1ZGs1STZMRUNHY3g3c1hvQjI5em5MVFYrMDhx?=
 =?utf-8?B?MFNuNWZaSXFvdEFIRE1adHNqWmZrZDk2bHI3ZE5XZjU0NlBicnN2YnpMVWww?=
 =?utf-8?B?YnlPN1ZUb2dMTnRLbXVLcjRvaGk3Wis3N0s4U3F3M0p1b3dwMnE3VURTSStt?=
 =?utf-8?B?TDFDczFsZFFZb1BCUS9CNEEraldnNklFY2pSS2RxNjZDVG8wc1lvRXZuKzNw?=
 =?utf-8?B?R214eEZCRjBFZmNISXFpQWI4TzZ1eFJyc0VsN3ExTTRrMlVNbmkvdU1JM1Ju?=
 =?utf-8?B?YkpQREZERUR6YURYUjBWSWVIOHVCdis3YUl5Zm1tbGcwMjZaRnBxQVJlaW9J?=
 =?utf-8?B?UVB1QmNIMmJzd0NSS1VGOWlYaHVlRC8xVDdDL0ZrM3NWUzh6NHdWdnNMbWJY?=
 =?utf-8?B?UXJCaVc0bHZZb2htR21nc2pBbE5kc0Y5VENqN0YwSkx2ZEIrWE1GRjZQdnVD?=
 =?utf-8?B?V25PRlVVN3FLb3dRU2dJbmNwRFFRbWZMeGJyUmNEb1RSRmNIRjlXMDhKVkVj?=
 =?utf-8?B?aHBmSHY0YnpUZyswTHA0OHdYUWpKOE4yYnYraTRNMUlsazlSNUhFWGxkbzA4?=
 =?utf-8?B?TklXbk1XRmpJN3lXbXZ2UytmVENrUlBjNGhzVm9EUjNHaWdDSWJrSE9vZmw5?=
 =?utf-8?B?RVhhZ2VPaFZIcDRpdllkQjBiY2lOOG1GS3I5UDRxbWdTanNiTHhBNFZLV2N0?=
 =?utf-8?B?dkhRODFib2gyTEFUd09FdXlVcmQ2aGdnRHNxMTFmbzZjM3A5UzNQdDh2Z0NK?=
 =?utf-8?B?MmY0emlDTjZLeHd4MWRZL2ZaWk9jdHcvVmUwd3A5YW1MVTVYWCtQbjZoKzNq?=
 =?utf-8?B?azU5RUMvakJxYmJBc3ZRdTBpWkNvblN5VDZOaGFoc3U3SXBIWENTWCtlNi9i?=
 =?utf-8?B?dGxUMEpUb3NQbEZhQnR2TS9yVndmVmhEbzZ3cE91M21BNXdTby9qanRmdjNu?=
 =?utf-8?B?TWlnajE1bXdURHhvc0FGOVdTc3N2OEhYZ09lekYvWEJ5aWxxWm1HbnlraWN2?=
 =?utf-8?B?M2ZYQndCR3E4LytpTlM4WW5seTFYQ1lDSW1MZGU4QUx4UisrclpLNmVSZGZK?=
 =?utf-8?B?NG9FbVJEQ0k2RGRrdlcvR05rQU52SG82bElsMThEOTA5RmNCeUJBQ1dLYWhi?=
 =?utf-8?B?V1dHd3pwT09lNFRkcDVoS2drdTk5TC9IaG5icU5tRTZpR2FuL1F5OU54YjhD?=
 =?utf-8?B?R3RsYW1DZnFnaC9FUitITk4va1FwdVpBbzduTUdGcnNVZjd6ay83dDlPczFh?=
 =?utf-8?B?ZzhvZnh5UlpsYzhNVkNmc3ZkOENpcU5uKzNBMWZJMTdTcytnSFFjVVplZVQv?=
 =?utf-8?B?eE9DaHlqblVwaXNVbzdjb2JYNEk2ZWU4OVhpQ1YzR1VhKzVEdEhyeGtkaU5p?=
 =?utf-8?B?QTd4ZFVvL2cwU21YU2wwcmpySkxwV2lLTDNNWS96UVVFekdXTEpQMnpGck9G?=
 =?utf-8?B?VXB3dFh4dGNRKzZpVEdjcEgyeEJjUlRvdjNtbVpNRFlCalhQMmU3Y2ZkTTVR?=
 =?utf-8?B?OTA1dXZoUzNrVTZ1QjJRbnhlZWFOT2xVeldrZ1FjMjk1UitrcFlVZ25KUXc5?=
 =?utf-8?B?Z0xtNlUvNEF2U0FSRmpmQW1vQ1Q4bHdrRGVaWWx4ZFJCc3Vkb1kzdTY3OHYz?=
 =?utf-8?B?SjhZVkk2V0llcUk5RitLWE9yVGVtak5CVlJBNDM4Vy9rUC81MnVVZFNnNnpT?=
 =?utf-8?B?dkdPRW9JbGpCZGV2eHA0MGJvMDhvMzcyK3JYYndxN0ZsL1FtMDNKWnFlZEFx?=
 =?utf-8?B?UDUrS0ZuamFMbkhsbzJMVWxFWnVmTUJxajQzUE55VVZVV3A5OFUvU0JFbWo2?=
 =?utf-8?Q?namz4LtOlBLkAhR6iyV3hV49lNyckQIwz4RBA8iUvL9WV?=
X-MS-Exchange-AntiSpam-MessageData-1: VWYqo/d+PW6xag==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e9845bb-57b3-485c-cfbf-08df64d5f3e1
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 11:30:19.4367 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ya6T/KeSWJtb9gv/Yt6p5z9PhQTqmox7bDOdo2TkNj6VIzCPyqXTHF95LuqAYFw+5/tT1gk0RA46qSAiFqKoAw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6487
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 18, 2026 at 3:44 AM JST, Alok Kumar wrote:
> From: Zhi Wang <zhiw@nvidia.com>
>
> The GSP boot paths pass the device, chipset, BAR and vGPU state to the
> VRAM layout and GSP_INIT helpers as separate arguments. These values
> are already available in GspBootContext, and some are forwarded again
> to the WPR2 heap and VF topology helpers.
>
> Pass the boot context through these helpers so each can read the fields
> it needs. This simplifies the helper signatures and their call sites.
>
> No functional change is intended.
>
> Cc: Alexandre Courbot <acourbot@nvidia.com>
> Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
> Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Alok Kumar <alkumar@nvidia.com>

Pushed into drm-rust-next, thanks!
