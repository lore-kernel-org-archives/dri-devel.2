Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 715C8606A333
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hL2jwFH+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E022010E0DD;
	Tue,  1 Dec 2026 07:03:46 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010013.outbound.protection.outlook.com [52.101.56.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5669A10E0DD
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 07:03:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sD7N/DpG54SCebnWxTM3K59liipr1CkzYTde+Ta4YX5DUwKPqAByxSlRjM6b9bopR8q1YPCu9ZDCsZcJwm4tzs0j7mCAO/q13w9jysR5cqhe6d6Bci5U1EM2CLdA7t2bIf4hYjdmQk5Aq+9AlV7ysbemuBgyKX9V+LOkAxdxitTmfKQD6SZ1OdQi05TN2ymV6e+DS7dShP2ODlurcmOLt45Uio//wKL4OkQbSrxj+nTTvSUN4MQyfGs8pd+nx38kceVCWRumu+uIehZJHv4yJQDcGJ5qHy1aDfHuJ8xZ8r8Ffr8hQYXtRX3/4LC6EP0/4OlzllTX5KPMKK+xQQP9sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q2v/w7Se/H6O5O5VEW4nmMdX9KxBXbOlCQhiktQDbb4=;
 b=q2ymVMwMg2kJN+0/2jJo77Vj1mPUP8NO8qKrF6bwtJX5Hst6eP6/X1vAhq2BY3IJhe+7ln5H7aR/oxTRx6qpCzmQHEL3lDQuUvWucBkX3VZCxzVXny6ULIvbiOZTE6CHuytK06QfTLMXcBhDiukXULHHIdPEDUA8sbas0BivBV1xbG95jRx6Ch4IfOD1eKWvwA1R6VXM7TS6tlPq7voiFA5wnX7Bo/2FM2sWh+wOfilFCE4RMQdrFgJqMMwc4LSwFiAa+Qhl/hNcYmgQU5adalks3MA+gpAre+DBPDY0CXKlBZh3z6QTl+iD3kUKDjFNjthV0nP9Dbh5AxbeP0pjsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q2v/w7Se/H6O5O5VEW4nmMdX9KxBXbOlCQhiktQDbb4=;
 b=hL2jwFH+RoZ3+jCW4RKc52mMCoYMwYEfaCg9aKQuoTU0rshMtXddnX+q95dHgjK7Hfsqx8Xq+iWNg/Gsk/FMEXzNX2XaCM/lTwi/DWkKjakDMraMawaVf9MbNEj9RuNUM2wHxSsbu+nPODEpoqSOWqYq1GXWTL0iucXifBKe6+biKS9lkCU/pfq3/n2rAxasZPQNWJzXMU6jD9gLLwx64CFyKoWAVBObTJ5+9WZPsvp9crE/G3pQzhCZeO/T3XaWG7XAK2E0qeuDRG1wwBHLr+EqWknzmcpeENEwx6zapzr1hG0jB4sXDdwk1BTLLCsakqPtbt5rN1DA64SCG2GG7Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS0PR12MB7971.namprd12.prod.outlook.com (2603:10b6:8:14e::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 07:03:33 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 07:03:33 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 16:03:30 +0900
Message-Id: <DN97D4PRGEEN.LFSA3YMCUKI9@nvidia.com>
Cc: "Yury Norov" <yury.norov@gmail.com>, "Miguel Ojeda" <ojeda@kernel.org>,
 "Boqun Feng" <boqun@kernel.org>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>,
 "Trevor Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "David Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 "Bjorn Helgaas" <bhelgaas@google.com>,
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, "Alistair
 Popple" <apopple@nvidia.com>, "John Hubbard" <jhubbard@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-pci@vger.kernel.org>
Subject: Re: [PATCH 3/3] gpu: nova-core: gsp: send the PCI domain, bus and
 device to GSP-RM
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Gary Guo" <gary@garyguo.net>
References: <20261127-nova-gsp-dbd-v1-0-0fb5f7c2ce63@nvidia.com>
 <20261127-nova-gsp-dbd-v1-3-0fb5f7c2ce63@nvidia.com>
 <DN8KKS8IR9CU.3T4CQMHJE2TBX@garyguo.net>
In-Reply-To: <DN8KKS8IR9CU.3T4CQMHJE2TBX@garyguo.net>
X-ClientProxiedBy: TYCP286CA0200.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:385::6) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS0PR12MB7971:EE_
X-MS-Office365-Filtering-Correlation-Id: 283ee026-896a-4605-8729-08df4f79368b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|7416014|10070799003|23010399003|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|4143699003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: XWWjYTdcbSZ2YRMv85jGyASOjA9ZyhWEzXsRMREeC44yeo/IIXI+ZJRDJoTj5utfcvwjrhl9/R+jnBcY5xg+bwBawnrvwoSDBiipItmJD6Z1VsMFO+1kjgwIiIGnAJYNMOaQDTFV/y5Tdgs26kiTSb7FdFvB4QgpSJFqEwOazPP5ZJiC4zd8BVycbGhBH3NCYgavqJWrC+1jkshOqQqvZFcTZNl/OPJUPIxKguK0K8/eD+PgBDiGn5K5oFzLs+B5WXq/e/2JCbEvPSPizguYjQDhDb0GlrphaGqLmS6aQWmAQrWn/sFKPTQ6WuDZeZWVX/BCaUWVTxx84R65AjRLkMGiFzIzuWnacilAMrcHjo4e+8ErXuuJSjxWqkXZZA/x2RaVdRsFGnEIYla39G8pyx2mXB7aVU0v8k3X8lsiO/ntPOMr67lPEYg4eRDWY2yqGYs10WOBTsg28xMU1K3PhGE24fDI/odiB+NXlnE6D9AIUj/csoBYMtbUa+tzcLx8/uR27oprxPWdb5sdD5qq8eKxcayIo9DScfeS3+VmoUbzIySCAj6Jc5qWh7I9JkCGvz0YlQVNuieOWs2NsNT/D+EvlSpT3o8/ZYrnyT89EGMKzP+SKDTqH8pE9d8o2p12tO9zA2yH2C5Ayk72H2Q6zh1XlvapCmdHk/0s+LiurDw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7416014)(10070799003)(23010399003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(18002099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MlcyNFdRUUMrY2hGbFd0S0RwOHc4Z1FzQS83Yi9SejZPY2Y1RG1YVEJHUFo2?=
 =?utf-8?B?ZHRlVGROZ1k0eVFaQWdsTW9HS01oQ25IUVBua3hqeFZGM01sZCt6TGt2SXhO?=
 =?utf-8?B?djVMVTNFa3ArQzVNZUd2WnVMVzVZM1p5Y3RTNUJ4bVZndWhaU1lDanZMdnBw?=
 =?utf-8?B?R09WaWtUYnRyVmVNUGZxcXFNeU5mZ2FhbFdmWHFVaDcwb1VmdWVnazM4WTZn?=
 =?utf-8?B?RVpvbWFYbVdER3grbEoyWmNQUzRHOVFXVENIUkRHZzlSSUUzS2pXaEFIajdm?=
 =?utf-8?B?UnIrZTgyYXV2bzdoUkRjUnZHZTl4bmVlOHZEV0hJN0duYUlscGh6aHFCelBN?=
 =?utf-8?B?TTdFekY3UVFZSzM5VnlrUVBTcCtUeE51d1BpenFQbC94Vzl5ekZiZ1FWOXRP?=
 =?utf-8?B?ampJSzdVL3Y3bTA5N2NrWWd1a2FZeUNlSEtCNW0zQ090WlNLd2N1Y3lnTVE1?=
 =?utf-8?B?ajBoUy90ci92b21nSk5EeTNqS2c4VjlzSWhocER3UFIvOVFOcjhZWXhBT21i?=
 =?utf-8?B?R25yWFAyeVllaFVHaXFGU0RGYUZXUm1kRi8xaXJ6cVhlYTE5eWNrUGx6QXhv?=
 =?utf-8?B?b1RQMHdZTVludnJrSHJHRTBpaUdZMzBmMHplbHJ1azcvd2thM2hrU0diTUlL?=
 =?utf-8?B?Z3lhdGpFcWtrWmtQcW4rN3hqTHgyWjlWY1VmWnJvOGhucGZmUlJ0WTVPS3c2?=
 =?utf-8?B?QURsWVFhZTUxS3Rhc0ZYbmRQZWdrSXpDbURDZ1BoaG1PTFZvcnJ5dUhYU21O?=
 =?utf-8?B?RjZieVkxQ2psdXYrN0hyMUVTcmxIV3pnanpoaUxtNlNWWEFPNUxlblRtMDZl?=
 =?utf-8?B?bXpVM29IcjljeTlxZXhiSG5lNEhDbTF0L2RlQWtTekRmRkZwR1lrYUVFRzVi?=
 =?utf-8?B?YVg2TWc0c3l0UGI2MC85ZHR3dVRLVnEwV25wM0p0WlprYVI3QThoeHlaT0R3?=
 =?utf-8?B?ZmtvSXoyRWh6dW96bWw4ZVRRb2Y0aWNJL0poMkFhOVpoUzJRczZCdW1vbTlm?=
 =?utf-8?B?Y1NjNU13VkxkbVUvcHJxTHBnc1dDbHRKbU9KcnU4UlFaM3Y2MVFCT25pSmxM?=
 =?utf-8?B?a0FFVnlvZVB4QWY4dlA0ejdCYXZ0NmE5dGZSMU1OTGpWOTA1cHRZdTRnVTJm?=
 =?utf-8?B?SkMyalBQekg1RzZrVHlNV3JLaFd0ZHIzeTk5MTJWaHpTR3lTUUVIbEg3YjFN?=
 =?utf-8?B?Uy9YMENyYWhVZFJmM3lVSjRSQ3lKbS9IckRza08yWmRObnU1LytOeEhOVTBa?=
 =?utf-8?B?MHl2VnM3dTNid2lBbklPdll1cUJPcldDbU5ZQVpIOXYzNlhocGJyTmJaL0FZ?=
 =?utf-8?B?VTFBNldVZWxzQ2NlVytZQjdydVF6M1dLcG9tSFZSRmNJKzRFSy80bEVnTWdX?=
 =?utf-8?B?c1FGdEo0cnhMS2ExRXdQWllCVVRUUDNIeElQak0rMExrUUJnV3lHNklZUGdv?=
 =?utf-8?B?N0FXWDJ2QWp4U2I0RmNEVUMvN0pTNjhoTnpObnBOS0lyOXB3OGIzOU51L2h3?=
 =?utf-8?B?cldRSExvWkIrVWhBWitPNDR5VzNucFdHcGVHWnovejB2Wm5XRmJjK3E5ZEQr?=
 =?utf-8?B?cjBBaTIyN1VNMUxTekpXQ0k2VUFLQURuMjd5WURHOUJnZVo0Y2pyRlhzSEVF?=
 =?utf-8?B?bkU0UXdxd09rQXVKYk1STUZoUHFnbk1tRmZzeW94RDhMQjJ0ZDNYQkR4b2lE?=
 =?utf-8?B?WEsrUHAzNHNVOWpGMmVqL01nbmYzTk4wc1VVdE85ZzlTZjdwdWlvSU90QUJG?=
 =?utf-8?B?M1UrejROaVpsN3orQmxwMHdYVGFwVWo3Z3J5ei9pNmd0N2w1NUdoOVdBR2pu?=
 =?utf-8?B?NU03L2xIUHdldGQya1BoMHh6L3JFWWFpbmN3WC9Oa1FnQ21tb0tURmM1c0Nw?=
 =?utf-8?B?c05kM0tSb0pnZ3dOZzhVWDhicEVKRGtsNmFraFovdTE4ZUlDRTBudHNycHhE?=
 =?utf-8?B?WlgxM3I0OEl3eHhiZ2Q5TnducVlDR0o4RzdPd0VXY0ora1p3bWhWeUlkNlVY?=
 =?utf-8?B?Y2Z3d0tjeFh1ZTJoUTBwMXkvUXA0WUlNaHA1amtBSmV6cndkTVV6ZURxa1Fu?=
 =?utf-8?B?THFGRVRySkQ1eTltbks0TEpJaThiaTJsczZEZkowR1BMemRCVlVJMlNaa3pV?=
 =?utf-8?B?Szh5aTB5ZEZSaEM0NXExdGhPa29RNTNtcmloOFBCeDNJajRaREJWNU8zQjhQ?=
 =?utf-8?B?ZVVGZXhEL2drSlRTZnc4SnczM3BEZlFpaUJjMXU2bXAvOGg3ekVrNE9pUnc3?=
 =?utf-8?B?VmhYVGY0Z1NaRldScVhER2ZZUzhZTWpYOWFrZENsTzNpUHFvRUNXdzRtd0t6?=
 =?utf-8?B?U2FGbjVlZ0ZtS1JSTEpnSzJ3VkQ2RzVPMHEyaWFid0xPaUdSaWVXczVhdERI?=
 =?utf-8?Q?YxKEBwEeeFO8XyhEyVaMgChDxilL6U68Xg1Sm5vX4WIjB?=
X-MS-Exchange-AntiSpam-MessageData-1: RjfGGj5S9Xg/gA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 283ee026-896a-4605-8729-08df4f79368b
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:03:33.7045 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xc73KAFOOrgBopvZrgcG/D5Pz8Ig8x4yPRXU5+7SxUbnnxkvv0+LAq+zpWAljHtMaT/LrjxHFbptkMDzuKXzfg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7971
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

On Mon Nov 30, 2026 at 10:12 PM JST, Gary Guo wrote:
> On Fri Nov 27, 2026 at 11:46 AM GMT, Alexandre Courbot wrote:
>> From: John Hubbard <jhubbard@nvidia.com>
>>
>> Open RM sends the PCI location of the GPU to GSP-RM as one word, which
>> gpuEncodeDomainBusDevice() builds: the domain in bits 63:32, the bus
>> number in bits 15:8 and the device number in bits 7:0.
>>
>> Nova-core's system-info command sends the PCI device ID in that word
>> instead: the bus number, the device number and the function number, with
>> no domain. The two words are equal only for a GPU at device 0, function
>> 0 of domain 0, so GSP-RM receives a wrong location for a GPU anywhere
>> else.
>>
>> Send the domain, the bus number and the device number instead, in the
>> layout that Open RM uses.
>>
>> Fixes: edcb134264f7 ("gpu: nova-core: gsp: Add SetSystemInfo command")
>> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
>> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
>> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
>> ---
>>  drivers/gpu/nova-core/gsp/fw/commands.rs | 30 +++++++++++++++++++++++++=
++++-
>>  1 file changed, 29 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova=
-core/gsp/fw/commands.rs
>> index 37b89e62387f..a1a5e0d5569e 100644
>> --- a/drivers/gpu/nova-core/gsp/fw/commands.rs
>> +++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
>> @@ -88,7 +88,7 @@ pub(crate) fn init<'a>(
>>              gpuPhysAddr: dev.resource_start(0)?,
>>              gpuPhysFbAddr: dev.resource_start(1)?,
>>              gpuPhysInstAddr: dev.resource_start(3)?,
>> -            nvDomainBusDeviceFunc: u64::from(dev.dev_id().into_raw()),
>> +            nvDomainBusDeviceFunc: u64::from(DomainBusDevice::new(dev))=
,
>> =20
>>              // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems =
wrong because
>>              // TASK_SIZE is per-task. That's probably a design issue in=
 GSP-RM though.
>> @@ -377,6 +377,34 @@ struct GspInitRequest {
>>      }
>>  }
>> =20
>> +bitfield! {
>> +    /// A GPU's PCI location as GSP-RM reads it: the domain, the bus nu=
mber and the device number.
>
> nit: the latter part of this line can probably be moved down to be in the=
 same
> paragraph of "function".
>
> Or it can be omitted completely, given this info is already available in =
the
> name and also the bitfeidl definition.

Indeed, it is a bit redundant. Let's remove it.
