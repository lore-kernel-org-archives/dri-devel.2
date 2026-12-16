Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82628606A339
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=G5a7uTem
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D83BD10E0FB;
	Wed, 16 Dec 2026 02:28:55 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012018.outbound.protection.outlook.com [52.101.53.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E56310E0FB
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:28:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=knRrdJHYqGeY08ImCcQAIMVuwX4tzKhV9DpyTmLUwHbSVsBdI7PXZtwFJ08x6bzzz+NUdKMvShG0SDr+jm/GtejoAsQAsmdwx+xypD1g+t4NzKRMnQYDxFU51Ozs/2lx/j0QXAVED1sY8hDuttJ1ojzyd5CMaVuXqhKL0ux9UBLdV0vjhImgR9iGq1foYHBfE1ELSdc1ccCUjMakp1DwYFNVaFBwsf+cM4Vqy5tdEzQPuqu0m/JFmA+L1h9FceIPl1tgNA02nPzA3f/Mn3Gk288d43raOC0cGoCNB2Q/8zLhwG5vaq41kvNEvbPLaP3LJnS6Mueh2GWo6BZD9SoH2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e/9ZvTh2AC41NMnWw/GLuNIogmXawUHyT3ae02CerrE=;
 b=bFadIEQn0je7ic1FWAl9WJxijy4ShmcSIaI5+mpchx3vQ9uK1BWC9akHqCb7UaqLW4Hznko8Mz7OOkduHfwSpYFtm+GbtyK9b7DuLG2a3RLtNKWoVnl6pnFqX8iWxvrNSy2ELaHyFRQJ8WzJJZRxi9CMvpR5kUukjvbE+Fm7ojlpx47NJ4besMhFVDd+CxtMKpPeZXu7mDaSMQEmW6gapxiLMVhSuTIMAvx5YoehcKwTWXVLn8fkhAr2X6TOAwi4JeIa8f9mo1xNDZlRf5WgHsutdt9HL8PBqfONRsFpnn5LgpdrBMN0pRE7KuZVIDbw/JDkkr8v91vNnseKYeYEWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e/9ZvTh2AC41NMnWw/GLuNIogmXawUHyT3ae02CerrE=;
 b=G5a7uTem0ZSWuts31HOIG6LyfKeFRkSYJcxKLmBRlPFYpU8Py0O2wMMJZGwdInEL0Wilt/afHrZa3K0H+hFny29CT9ocUmwh9Bq2WMEGXoyWmfhUbFopbZbuKQz81A1jeOzjKEKONJrROV+33dL6RXD1soHETW4s4jY0Uhq8U/MPk8rIm0MaE9h7MtfA633L2Df6VWPYPhEA0KmQBUVRXHtYIrEvn0D4aGvjgE0aDSCzcRcpypsXWkHfTEKhoQexu/MWAli/Pshe+b1vf6q4BdiPslTxqrNXFy8IT8zi99VatN7hn4RabW7IvNufL1+//npovjrFJL+JSn+TyZrYEQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS0PR12MB8069.namprd12.prod.outlook.com (2603:10b6:8:f0::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 02:28:40 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:28:40 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Subject: [PATCH v3 00/18] gpu: nova-core: switch to the r000 GSP firmware
Date: Wed, 16 Dec 2026 11:28:35 +0900
Message-Id: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNywrCMBBFf6VkbSSPGlpX/oe4aCZTO4KtJDUqp
 f9uUhF8bAYO3HNmYgE9YWDbYmIeIwUa+gR6VTDomv6InFxipoQyMh1uS+6FEDzcaISOQw0anKk
 2VtQsSRePLd2X4P7w4nC1J4QxV/KiozAO/rF8jDLv3nH9G4+SC25laTSCcQ2qXR/JUbOG4cxyP
 aoPX8o/XyVf2MrUDiy2CF/+PM9PECpoaP8AAAA=
X-Change-ID: 20261202-b4-r000-switch-c9c3cd685b09
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0369.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:79::13) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS0PR12MB8069:EE_
X-MS-Office365-Filtering-Correlation-Id: a8ed71b7-6c45-4289-f0ef-08df5b1c4c2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|1800799024|376014|7416014|56012099006|11063799006|6133799003|3023799007|921020|18002099003|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261026140227099003|261022075727099003|261026121527099003|261021121427099003|261021123027099003|261102130727099003|261102123227099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 5lpKDYYNCEVK2ZoJNz0zgOrR+n5e0bzEexrNzlPC7F6UemnML44gmWv+pqbjJ1ZXrt/AtXsxTVIUGwB0KqcPwKGY0hoferOknj41FdKbgWdq/Aopgd+Yka8qZpMkad2hknmjeJgT+dHRZJbMIXFpA7sw+3sGd939PflI7QFyJStXI4pGiWKIYaNG+oBI8wxDClYDuxxCO0jOmSVYcA6aUU2VWu7b2WwirvD66iF9jA/T6vjBFHhRS11Z3BXWJI/BpiU/bQ757ow50JULrXn1MwNSo09nIdBDjH9D9yZt3An5051gztKD0FosA7W2LkltMhQT1LZgkbJR+EinZ5+WXPFa8S8CGv/u1A2Be6AiDajiu0FB0fPkQ7MsA+L3uKdaqC8rQXgL2ySjko1TIB2EXhn8NLegRwUhsaltMOl/CcJc878jKhOzkLmfaXq+sexLFt3qGccCTO3eDvIC+4MK277oE76pVx4afy4AyB6876670XKWLYe9PqB5PlRn3WlHmF8QqRkAONsBVrmKPk0Dg3xb6B/OL97Xb/6Ot5QY3pDihjRJJZISXR8U4FA7kx02TIuVG1/e52aBCC6QNO4QKdLmPeH43mb7qQEc8kEYJ8Z54pKze/+llc94h0IB1th0D/mF9Oo+Oo/8HuJoTrYxswd3aYN6cMh5234DZS0v8/cs/oBGeIkM2CIYO62dIYPNAwOMWgogr4V2fumXEM7I2w==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(7416014)(56012099006)(11063799006)(6133799003)(3023799007)(921020)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261026140227099003)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102130727099003)(261102123227099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T2Iwa09OaWFZSEgyTEc4RlEzTTV1TWVtclpQWW84YkxRekp1clJ4bEFXdGRk?=
 =?utf-8?B?M2ZjTDV0cVNjOXpzNVVjb2xYRjg3ZGIzcDJaa2FPRFBFbDNYOXZhMkgwdnh6?=
 =?utf-8?B?L0p5bmZWUWlheGhKWVRXVE9PeTIvQllUVGhPa0crSXgxdzVOWTJmYTl6TXVU?=
 =?utf-8?B?VHkwU2pEMEtHV3RHeG1GeVdVdFphM3VUNnV3RWF3cUFHelZVclNiSS9XVkdB?=
 =?utf-8?B?V1k0NDJYdVc2eGJBWWdhRThIb1lCQy9FV3JIZzFrUzV0Sjc0bmMwQVVTcnRD?=
 =?utf-8?B?czZJb3F5TjhtUXFVVnBsbkdWbVpUMzdvNkdHQVN0YkRZQnVtT2hZbi9ZUGZV?=
 =?utf-8?B?N1ozdDRtVUtMbll2K0kvQjJHQ0dYbHpMZjZvemdEZWh2RG5RNTlZK2xremJ0?=
 =?utf-8?B?aGVocTMvcjFuQ1IyY2xMWXR1UjVTd0xKQkY2eFlmVlVHc0NPVnI0dittRzVH?=
 =?utf-8?B?dUlWTkZ2K3REWUlqTTZkRmpHVVd5aEVSKzBpaXlKQVpNSmwybkYzeFlLS2p5?=
 =?utf-8?B?NVlnRXcxQVZjV0hoQlZOTnZFNzJMVnR5ekxkWHBWWnpiQ2lvYWZwVG1VbWMv?=
 =?utf-8?B?RW9oN2QvT09uSjAwYVJYUXJXOG54ZXR6VWxZN1ZhYmtyNzExK1lnMEZnaVlv?=
 =?utf-8?B?U2dKMlgrTDVQeGhxRHB5REpMTUQreGRXK0wvWnk5UFQyQzQ5eFpkQ1NrWXU0?=
 =?utf-8?B?ZkpVOVNFcEU2YnZXS0M0MEpMaDVmYmQ1cFIrOGlVWmVkYjlpQmJZb3NVeXVq?=
 =?utf-8?B?VlA5K0dIV1p4NjdtdE53eHZocjVjVW5obGVvUFFFcEhWcW9QbmhycWZPVitI?=
 =?utf-8?B?UU95RzRGa2ZnNndVdnlWZDVWL0lvRW5DY3JaRkpSMUN2UFFuaUtQNTdPdDlI?=
 =?utf-8?B?YURXOXdUazRzdDZWQ0NSNE95aGd3c20wcTFZYWZOM1hMMXBpdWpkTG8vRnZC?=
 =?utf-8?B?cm1DR3A3SS9LVDdiQUNteGZnV01nOEl3aTNhQ3FGRTF5QU16a2FwcVlpNTVD?=
 =?utf-8?B?SGdhVjFSLzQ3bzIrODNlaU5WcWVXQnM5SE9xdjJCWFJuc3hLY3BlNUp5YmZM?=
 =?utf-8?B?akdGVXlrTlQ2a1VFcmthTlFsT3Juemp6M3NKdXZNMHVteDNxdTc5QXZ0ZmtO?=
 =?utf-8?B?MENSNHltd0ZMUlhtWnpqbFliRjgzQS9OVVJhUEZGT3lScEp5M1JkQkdlNVcy?=
 =?utf-8?B?MlA0MnBtYXZNS0M2NlV3N0hRTFlPMzREcWt0UVQxWElKR283dGJOcCtWL20x?=
 =?utf-8?B?bmpVdTVsUlZrclAzM1dvbUU4OC9acndMeXJ3c2RlanE5anNtb2hJUk1oam9x?=
 =?utf-8?B?OGxuN1p4V0tyY2dYcGRrNFFYTWwvMGtiRlVRN1hlSm93ZUFOdHVSc3NvM05W?=
 =?utf-8?B?NEtOK0RIbFpzUzRxUGxhdzdPTmc1c1VoeDFXaHJodzM4VnZhaEtHcmh3QytM?=
 =?utf-8?B?Y3F3aXFCYlNFWUUrT1k4NmlXNVp5WlRXNnVYbHRoMHJjZ2YvRVBYTWtvOEdV?=
 =?utf-8?B?U1QvdmJsZWczaUY1bU5adjRYWFJjNmQrd0h5V1Y5dDVEeW04TDNMQ3J0RUpE?=
 =?utf-8?B?SDE4K0F5ZDdzamYwOXYxcklBT0lDQ0xuaFAzSjEvdko0SEhTVEpabVhlaVN3?=
 =?utf-8?B?Ynd4cVJFc2NDN2lGOUR6NEthUEdqV1hWSkYyNlNWeVJTR29taEh2OEhXdzNq?=
 =?utf-8?B?aVZUZUplMDJLZXF2MFptWjVXVExpM00rUzhUR0NxM0hBWmhpZjVPdzNFRk5O?=
 =?utf-8?B?WExId1BoQXlURWVaRnU4Zk5keVdtZS9BNlQrdC9CYW9zMld4MFZHSHBoUExD?=
 =?utf-8?B?RzJiNVEwaDE5SzhwaWhrZmxXLzVFTjgwSUxRUXNlV2ZwTFpmUFc1VC8zV2Vy?=
 =?utf-8?B?eVlBbHFpWVhjTWdYMnhESFdyZjZKbkhOditrNDkwM01zdmdYQit1RUdXZTJW?=
 =?utf-8?B?cUhYVWVrdVZNcTU4RjZrSThoYm1oNEZhL0J4UUJyNUhEQXVhWndYM0FFOXkr?=
 =?utf-8?B?bWh5ZWZaK1c4UW1hekNJMThIZlJsK2pHNk5mK1dUVjl0dmRaK3pUeWJkOXZq?=
 =?utf-8?B?VHM4T2xmdThXT1dwN3FGblFNNWVqS0t4WHd5SlJzK291c3ZNVmV5ZEwvU09K?=
 =?utf-8?B?bnRTamJnRXZGcnRKZHYyYmJjaGRVdHhmZWZXeUVDcGFEQ1dhUTRSMThVNVNF?=
 =?utf-8?B?LzNaUkJFVWljbFdpSjhXSEFzWW1HSjdLTXkvNDFyR3ZrNlJWejJaclR2VlVm?=
 =?utf-8?B?TXBtdTJUSEJ1ZFF3TFcrbEJaWkp6SGM0WXJHY2xibFI2SkZNVHFFK2Yyc0xE?=
 =?utf-8?B?YUREU0F6VW5yZE84YzJKSExidFRYbzc3N01LeEgvU3JWeTdxU3pvaHlUQm1X?=
 =?utf-8?Q?cZIzdXWqARocGRYayyn4w6H+xEcyHAgQ5qm00RgduG3GO?=
X-MS-Exchange-AntiSpam-MessageData-1: KE3bo9criYS/2g==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a8ed71b7-6c45-4289-f0ef-08df5b1c4c2e
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:28:40.6933 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Nl3WIRK/SKO16fu5ouP3/9zrIa9OV5OaTTyxoUSvh8JRoNfzgDX0YZ/L7JO8xe6Mf1Fxsnb+dK/KDkrvfl5Hxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8069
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series completes the work started in John's r000 series [1] and
switches nova-core from the r570 GSP firmware to the ABI-stable r000
firmware interface (used by OpenRM 6xx and later).

Because the driver boots a single firmware format, the incompatible
parts of the protocol (queue pointers in BAR0 registers, MCTP/NVDM
element headers, GSP_INIT/GSP_SUSPEND GMC commands, load-and-execute
events, ucodes and state monitor buffers) must switch together. To keep
that switch commit as small and reviewable as possible, everything that
can either run on r570 or be compiled ahead of time is landed first, and
the removal of r570-only code is performed in follow-up patches:

- Patch 1 is Eliot's fix for the PCI resource indices of the GPU BARs
  [2], which GSP_INIT needs to report the correct BAR addresses.
- Patches 2-9 add the remaining r000 building blocks (GSP_INIT with
  SR-IOV VF info, GSP_SUSPEND, and the ucodes loader).
- Patches 10-14 perform the parts of the switch that can be done
  non-atomically while remaining compatible with r570.
- Patch 15 performs the atomic switch to the r000 GSP firmware.
- Patches 16-18 delete the now-unused r570 code (GSP sequencer, r570 RPC
  commands, and r570 bindings).

The tree right before patch 15 has been tested to boot on r570, and
patch 15 onwards has been tested to boot on r615 across Turing, Ampere,
and Blackwell.

Based on drm-rust-next.

[1] https://lore.kernel.org/20260918010719.1176945-1-jhubbard@nvidia.com
[2] https://lore.kernel.org/20261214-b4-r000-preqs-v1-1-0083b9985784@nvidia.com

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
Changes in v3:
- Include patch resolving the PCI resource index of all GPU BARs. (Eliot)
- Use `allow` instead of `expect` for rustc 1.85. (Eliot)
- Add TODO to use TASK_SIZE_MAX or TASK_SIZE_64. (Eliot)
- Guarantee NUL termination on returned GPU name. (Eliot)
- Use GpuBar to compute the correct resource indices. (Eliot)
- Log drain errors during GSP shutdown. (Eliot)
- Check element_len against the cmdq readable area length. (Sashiko)
- Fix build breakage in the GSP sequencer removal patch.
- Make Falcon::dma_reset and Falcon::wait_till_halted private. (Eliot)
- Rebase onto latest drm-rust-next.
- Link to v2: https://patch.msgid.link/20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com

Changes in v2:
- Also use Self::new in Default implementation of Key. (Eliot)
- Use zerocopy::IntoBytes for GspInit payload. (Eliot)
- Use GMC_MAX_PAYLOAD_SIZE for GspInit::MAX_REPLY_SIZE. (Eliot)
- Use bitfield for PCI device and subdevice IDs. (Eliot)
- Send GPU BAR physical addresses and max user VA in GspInitRequest. (Eliot)
- Send host OS type, page size, and sys timer offset in GspInitRequest. (Eliot)
- Add SBufferIter::len and flush_into_kvvec, and use it in GspStaticInfo::read. (Eliot)
- Include patch setting GPU timeout defaults in GSP_INIT. (Eliot)
- Import GspSuspendFlags directly. (Eliot)
- Move the FSP alignment comment update to the r000 switch patch.
- Update obsolete comment. (Eliot)
- Make resume_gsp_rm private after deleting sequencer. (Eliot)
- Keep waiting for GSP suspend even if cmdq drain fails. (Sashiko)
- Use mb(Full) instead of dma_mb(Full) for BAR0 MMIO ordering. (Sashiko)
- Link to v1: https://patch.msgid.link/20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com

---
Alexandre Courbot (4):
      gpu: nova-core: gsp: nvkv: add const constructor for Key
      gpu: nova-core: sbuffer: add len and flush_into_kvvec
      gpu: nova-core: gsp: re-export PowerStateLevel from gsp::commands
      gpu: nova-core: gsp: zero-initialize FMC boot parameter structs

Alok Kumar (1):
      gpu: nova-core: send GPU timeout defaults in GSP_INIT

Eliot Courtney (1):
      gpu: nova-core: resolve PCI resource index for all GPU BARs

John Hubbard (11):
      gpu: nova-core: gsp: add the GSP_INIT command and its reply
      gpu: nova-core: gsp: add the GSP_SUSPEND request
      gpu: nova-core: firmware: add the ucodes firmware loader
      gpu: nova-core: gsp: define GSP_MSG_QUEUE_ELEMENT_SIZE_MAX without bindings
      gpu: nova-core: fb: increase Blackwell reserved memory sizes for r000
      gpu: nova-core: gsp: drain the message queue while waiting for GSP suspend
      gpu: nova-core: firmware: add r000 GSP bindings
      gpu: nova-core: switch to the r000 GSP firmware
      gpu: nova-core: gsp: delete the GSP sequencer
      gpu: nova-core: gsp: delete the r570 RPC commands
      gpu: nova-core: firmware: delete the r570 bindings

Zhi Wang (1):
      gpu: nova-core: gsp: populate VF information in GSP_INIT

 Documentation/gpu/nova/core/falcon.rst             |    2 +-
 Documentation/gpu/nova/core/interrupts.rst         |   30 +-
 drivers/gpu/nova-core/api.rs                       |    2 +-
 drivers/gpu/nova-core/driver.rs                    |   66 +-
 drivers/gpu/nova-core/falcon.rs                    |    4 +-
 drivers/gpu/nova-core/fb/hal/gb100.rs              |   23 +-
 drivers/gpu/nova-core/fb/hal/gb202.rs              |    4 +-
 drivers/gpu/nova-core/firmware.rs                  |    7 +-
 drivers/gpu/nova-core/firmware/ucodes.rs           |   65 ++
 drivers/gpu/nova-core/fsp.rs                       |    3 +-
 drivers/gpu/nova-core/gpu.rs                       |    4 +-
 drivers/gpu/nova-core/gsp.rs                       |   11 +-
 drivers/gpu/nova-core/gsp/boot.rs                  |   90 +-
 drivers/gpu/nova-core/gsp/cmdq.rs                  |  378 ++++---
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs              |   26 +-
 drivers/gpu/nova-core/gsp/cmdq/rpc.rs              |   42 +-
 drivers/gpu/nova-core/gsp/cmdq/rpc/continuation.rs |   10 +-
 drivers/gpu/nova-core/gsp/commands.rs              |    7 +-
 drivers/gpu/nova-core/gsp/commands/gmc.rs          |  169 ++++
 drivers/gpu/nova-core/gsp/commands/rpc.rs          |  284 ------
 drivers/gpu/nova-core/gsp/fw.rs                    |  530 ++--------
 drivers/gpu/nova-core/gsp/fw/commands.rs           |  551 +++++-----
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs   |  385 +++++++
 drivers/gpu/nova-core/gsp/fw/r570_144.rs           |   31 -
 drivers/gpu/nova-core/gsp/fw/r570_144/bindings.rs  | 1060 --------------------
 drivers/gpu/nova-core/gsp/hal.rs                   |   13 -
 drivers/gpu/nova-core/gsp/hal/tu102.rs             |   12 -
 drivers/gpu/nova-core/gsp/load_exec.rs             |    3 +-
 drivers/gpu/nova-core/gsp/nvkv.rs                  |   11 +-
 drivers/gpu/nova-core/gsp/sequencer.rs             |  353 -------
 drivers/gpu/nova-core/sbuffer.rs                   |   36 +-
 drivers/gpu/nova-core/timer.rs                     |    1 -
 32 files changed, 1450 insertions(+), 2763 deletions(-)
---
base-commit: a419016dfb5419993790b900be28ab9ef88b601e
change-id: 20261202-b4-r000-switch-c9c3cd685b09

Best regards,
--  
Alexandre Courbot <acourbot@nvidia.com>

