Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17105606A330
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=h77MM8UV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6864D10E2BB;
	Mon, 30 Nov 2026 08:42:43 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010069.outbound.protection.outlook.com
 [52.101.193.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A4EBB10E2BB
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:42:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FdWfLdUGtduxITcR+nJRNWulMuMWXn5CbXAvFbsH4FWoGvbf+DM+/O2HL040Do+hQ+dipbbmhWr2c/ySzUs99i1BXF3O+MI8ba/KgBJKRfy/Sf0nK7rP96ZIXcqngbYriHcDV9jnZmdmOEOcpkzsVU03fEOJP/nCAD80Y92Rkgycur8R56sbTfjF+b3hh7/gHcAE9EekK5X6YLNa+K8/q45kH+k+pRpGgbzjTiU+beJwDgIhvYFtJQJlND0oEj24l2vlVQF2Yxc3C7cL+s4XS5NrL/L6MePwLeNHoawWp9cPYXP0cf39ERUw2qGNpMS/Qfd/638u0LU2yA3MQpBuxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dpkv+vCcM40kI+GzG4mjej3aroxynZaONz/dUenE2uc=;
 b=qSNjL7ULTkAhlSGyBQXhHxZlWk6/6KBE6Xvz5Mp86E8FQWPevZvItUYClQthrv8daTHy5JHkHFS1jE5fZhHqD44piepe4bTIik9TgHMvuDyIxeRBHCV2AlGE9Ejym6Do9Vow+IR70tPn//6Y/OdlkckUzzF/v6C6F0fdjcJ7acURhdzgaaS+rVqoWSKokT5oVCqRScR82me4QvL3UdCqNMrByuz/gIAlkfEJN9uzPhxp7TXUAi3rCy+TdzwvBogeIh4DZeuZUc/D82yxlG7PJ7CccZKkKktK5thoLG3tN1UBpawYqgSRtTQJHALS9/s0kgmQrzFmgGIYJ3nfxViBsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dpkv+vCcM40kI+GzG4mjej3aroxynZaONz/dUenE2uc=;
 b=h77MM8UVi6oZglydarRDwhDAxqAiE3VdKZSZvfSRN6feHWne2fjQQBKQzNRUXHM8Nb33bvutkh/ndLnvLYXZJPzOxnaYoy0HTmq89C9jFr1gJNdTQ2mafgFk6B1ZDv5cz770mHHIINVvXhCQxws0Xta21gitEXoh0oVSNDW4r5BR0Zmutb+qbUUNSqUIhjnFC/DF0CNprgR7MQ7NPyfcjQNqMAvYLmPkxveO1gfz3ZWoIuk8UWL2vPJZxNr5PcB3dnQiqw1k3lru+rFn2Bcym2Z3N0R9KvjHJ3amZHhJ3xhxdMzfmWQ/+CclT3WLKoTTVvI2LppkGhirX5PRzBFhtQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS7PPF5A996E821.namprd12.prod.outlook.com (2603:10b6:f:fc02::946)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:42:33 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 08:42:32 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Subject: [PATCH v3 00/11] gpu: nova-core: gsp: preparatory patches for the
 r000 firmware
Date: Mon, 30 Nov 2026 17:42:26 +0900
Message-Id: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NzQ7CIBAE4FcxnMUs9IfgyfcwHpAu7ZpIDVSia
 fruQr1oYjxOMvPNzCIGwsj2m5kFTBRp9DlU2w2zg/E9cupyZhJkK4RU3I/J8AAAPE6mJ99zDY1
 Vrmk01orl3S2go8dqHk/vHO/nC9qpQKUxUJzG8FxPkyi9f34SHHiNxrVYWdC1PPhEHZmdHa+sH
 CT5QVTwi5CZMK4DpXPJtOKLWJblBf6ppH0IAQAA
X-Change-ID: 20261127-nova-r000-staging-905c7f559e47
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4PR01CA0057.jpnprd01.prod.outlook.com
 (2603:1096:405:372::9) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS7PPF5A996E821:EE_
X-MS-Office365-Filtering-Correlation-Id: 7703e75c-f36a-4e04-e3a5-08df4ebddfeb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10070799003|10067099003|56012099006|261026121527099003|261026140227099003|261022115727099003|261022105027099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: RGPIki+LYV57XLVTZ0xoLfucpLzY0V8CLkM0CYr6UGcCdys9zCgPmNjqDL6HjjuRuZYbffBYSBDhulcSO712T/Pn7GtyFGmw0MhmeQ8vAnu5OwCPrSaLdvAPWIdn/fTtBl8e0IE0RSmXB4san7gr+5wuHsJXM6yfagoIQO8udoAXu1AGYFk+y+Ewjnr8dqIIEqW2QcrqomPHWIxUEFs5Hk3oajtNKQjSnac4HyG/OF15xcbi331x8bQlQQu4kVH4oq4EsfAkL90ME4otUpBZL1Gx21j7iRwCbFnON0VtKqM++AXi3Evu37iCb0ILK+PddMNkBVeSKz9Hqj+WARubswJuk2zYaN1ggkrldT2A3F2PqPG1EYk0n67KZ/sTKmDm3k8r+HTq08LWGuREssHBhk0ITvI6UpamENJD9CzAQnXMk/eLmyZhKog2Kfl+Acv/lR5ebAfmyrdVkAprHn8YmhZMQK97QEYRd1P4X9fW7O7OLqQzcrrg6GMAqlsbfpUlVudnYMI+Kr1sbZHQeJQRxjTTv4r/JeVJqOA4crIW6M46c2uBFeM00HYBfxbBENCCenpQQai52GlFxP1OIZA4ZqXoJaKrAcX57nKuN84oYoBp4vMF7ueKyOUtVjId4UKJP6O0fLoZ3ihap0hPm3dmKFweLTF3h4yFOf/RY1fmBK4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022115727099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bDFkbTBMc0ZBLzh5SGRKZHY0c0RrT1VYSklLZHlwVEhCeGJVMGpSRUJ3WVVr?=
 =?utf-8?B?VmJXclgwWmd2bVZ5ZzU5czlHWXZ5T29KUkdWek1QVnNhOFZuUzVVSktFM1Nt?=
 =?utf-8?B?Mm5OMVduak1DRXMvNEZHSGdFbGg1czNWdFVYbFRwZko1Rm82OVdwbDMwWDBZ?=
 =?utf-8?B?R1NURkpubXNKcGdYNTRkZU1GTDdoTzVlZ2FFamI2QnJiaHlUOWhrMUN3c2Za?=
 =?utf-8?B?RTJXbDVFdXJqNGk2ditiMHNhaG5JVEk2TkQ0R3l0NVNnREtSYkZPWkVrOVpH?=
 =?utf-8?B?QjFTTnFwSFFhOFUwMGw1SWo5ZzFUcGwwdXpKbi9ZbmZNdG9HYkk1T3Y1NEVk?=
 =?utf-8?B?Z1hObGI2UW03R2ZLLzdyd1QyT0J6bUJNWkhRWFpDdlFOV1B3Yy92MVJXSEQz?=
 =?utf-8?B?MTU0bGxwY1lQUjhWOVl0S1lZU05YaDNud2xXTC9La2hXR00zcnMvSWdwTWgy?=
 =?utf-8?B?ZGxHdnJZc0JjblZGSUppUUVMalQvaDMzQnVHQU5FSkZQaDhJcWpwTENRSFpC?=
 =?utf-8?B?TWhmN1VMM0tJeEpDRHcyV3ZwcnRCdkxKSTVLTjY2UWhFN1lFai9qSmxvYzlr?=
 =?utf-8?B?ckNmdnBVenlTYzBTNXJjSHFYV3RwZEJ5RUUwaFN4NmZqMDhsVTFNdDFURkpt?=
 =?utf-8?B?MmpHd3pjSHZLT2lxNmY2RFAvQ0haaGdQK2JsQVI1Qk9ZUnlnb1NvT2MrVEhw?=
 =?utf-8?B?cHlrWjVTQnl2NkpuNjF2d2pEK0pBSTBQQ3prZExNcjltVExIaDQ0S0xNYkUw?=
 =?utf-8?B?K2pNemhERExUR2xBTWUyL1Y4WnZpM2NieTdTQzFtWjV4dUpaYi9FWmwyN3p1?=
 =?utf-8?B?Y3dVaFBMWS80ekRUelBZY2VJZXNGQnhNWGs5M0ZMOElyeldUWnRtcGVaMGQ0?=
 =?utf-8?B?b21qUXp6S09sQlZ5M3dUMm9IakxoNFMvbWZNQm9ZQVlBY0xBais4NU9Qa0E4?=
 =?utf-8?B?YjFJWGpMTFArK01EbUJQSVgrdEVpSE5vQnFXR0NOVEU2NFJObHViMGNPYW5v?=
 =?utf-8?B?YjZXUExYbk9UcDVNazMwVWRnbGpydGdOR1pGQU5aTWpJTy8rNVJ4SDM3a3JZ?=
 =?utf-8?B?OWYxdVo5U0FnYmhMZTdrUXd4YXdTR3dVdmYvUjVXZ3IxajZUWTBlRzJkRXlu?=
 =?utf-8?B?VHE4TEdRTWdGYUwvQkhsS3pYV3JBejlSVVNCMDlmQ0VrTlkrV1NhZDNIaUdM?=
 =?utf-8?B?SnRYVExQZHZqTXNnbExlUW1QWWJ6UHNCbmxjQ3I4OWRXY09VWjFzLyswNFh6?=
 =?utf-8?B?cUZKclh6ZktaTTNkL3E0aEpucWcrY1F1RlREMW8ycW1qOXZHUFVCZjJPZjQw?=
 =?utf-8?B?QWVsTnY1Zzc0SHRxeXlzZUU5ckVRYmk1TGhLWjR6dEJKY0VuYVJOclFSTHh6?=
 =?utf-8?B?OCtmWkJQOFJ4SWFXZ1k2UnNTNjdjYmJySE5pUURxb29NdStMcU1XYXI5aFFW?=
 =?utf-8?B?SUFXZE5HQVJlN0c4cXp1djhoYTZXZElXbmEvQ09PU1F1d2l3WHc0UnlsU2hx?=
 =?utf-8?B?b2FETDR3dzAvUjFqV0UzOTMzbWpNRXo2NUxYcW1YZXdGOVp6NUU4bTJGNDQv?=
 =?utf-8?B?Tnc2M3JYZEhXc09HRjIrWUMvdUxka29TNThhWW9YWUpCMEU2K0lEWXJUa0lH?=
 =?utf-8?B?akhLZzlpYVJWWFVpN1dLNXF0RkVvSTYzM2xYT1JpZ0MzeE1GbVZnWnl3VjIv?=
 =?utf-8?B?UHF3NlJLWVhzR3Jid2oxYXBiQlZmR3ZPektZbmN2bnhCa3BFZjk1Y1BEeGNh?=
 =?utf-8?B?NnJ1QVFma3dXSjVLMDRFVUFsbXA4WEw0RUQxNmNsZXJQQ09Dd3l5N3JjV2R5?=
 =?utf-8?B?NjBLNXpKeEptWkxkblcrd3N1QW5ybjZXL1VqZ2tWK3ZNWkV3N1FpbWRFYngr?=
 =?utf-8?B?TEtKSE9hem9tOE1YQ2h5emhOUHJ3ajFYR1lveHdHeTlMTGkxVWxaRlIyNEJn?=
 =?utf-8?B?aERnaW8vRTltaTAxdFRWUjFWOFFvS1IyKzM1M1RsMzN1YkthWG1EYlZJRmJY?=
 =?utf-8?B?bENuYVQwbjlvRHN6OEprOE1VY1h4SkZUekVEamRnRlhRUTI1eEJsR3BoRjdX?=
 =?utf-8?B?VE92RmJ6Y3R4eFJZWm5HYnNjK3BEa2l0TEV4OThLNmpGcktnSm1ZK2VzOE1w?=
 =?utf-8?B?UDVVTmg4b1hYMlU0WGZaYW16akw2elZwbXZLU3Z4WTZnVjVGbFpMRVZQVkxx?=
 =?utf-8?B?RDA0RkgyQ1NzRWVWOUZWZ2RnR09PZGhFQmR4TWtTTFpBcmcyUjFBQXJOUXNT?=
 =?utf-8?B?VXYwbXJTdFcrVjZyNHZsMk1Ed1pDdFhWYVZFUjNUUVppTkdyY0FjcFJ2Tkla?=
 =?utf-8?B?dlByMFVQQ2JIdERoSjIyaVhnMzI1VVNTcjlJdWttcWtadElvcXU5TUNuZ3du?=
 =?utf-8?Q?EaUhJ/7kQBcnp+2lhJLMq893gSn0gH3DjFjgg6pFGh9ld?=
X-MS-Exchange-AntiSpam-MessageData-1: +YdHQvsWHQu86g==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7703e75c-f36a-4e04-e3a5-08df4ebddfeb
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:42:32.4068 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dUKw9rWake0rgUdFznYP37y4k10mL4lwRUKCkpG3u0FH0063LH56JBN0NW4ylllVARv/ACUK/RpvphSaUbghbw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PPF5A996E821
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

These patches come from John's series switching nova-core to the r000
GSP firmware [1]. They do not depend on the switch itself, and both the
rest of the r000 work and the vGPU series build on them, so I would
like to get them in soon.

Patch 1 adds the r000 queue element header. It has no user yet and was
previously posted on its own [2].

Patches 2 and 3 make the static GPU configuration something the boot
sequence returns, since that is where r000 provides it. Patch 4 adds
the GPU short name and GID to the schema of the GSP_INIT reply, which
is not used yet either.

Patches 5 to 7 prepare the log buffers code for the extra buffers of
r000, without functional change.

Patches 8 to 10 tidy the command queue constants and make the msgq TX
header take its values from the queue layout, without functional
change.

Patch 11 moves the loading of the file referenced by a TLV into the TLV
parser, so the r000 ucodes loader can use it.

Based on drm-rust-next.

[1] https://lore.kernel.org/20260918010719.1176945-1-jhubbard@nvidia.com
[2] https://lore.kernel.org/20261117-msgelement-v1-1-b918ffae5e7b@nvidia.com

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
Changes in v3:
- Move MCTP_MAGIC to an associated const. (Eliot)
- Drop unneeded `#[allow(dead_code)]`. (Eliot)
- Use `assert` instead of `static_assert` in const block. (Eliot)
- Use `from_safe_cast` instead of `u32_as_usize`.
- Avoid unneeded saturating add. (Eliot)
- Remove unneeded `u32::from`. (Eliot)
- Convert `core::result::Result` to just `Result` when moving code. (Eliot)
- Use writer to write the init arguments. (Eliot)
- Deconstruct `self` in `is_empty`. (Eliot)
- Remove unneeded `map_err` in the TLV code. (Eliot)
- Link to v2: https://patch.msgid.link/20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com

Changes in v2:
- Use an anonymous const for the queue element header checks. (Gary)
- Import offset_of for the queue element header checks. (Gary)
- Derive the zerocopy traits on the queue element header. (Gary)
- Add patches 5 to 11 (log buffers, msgq TX header, TLV loading).
- Use the defined constants in more places on patch 4.
- Link to v1: https://patch.msgid.link/20261127-nova-r000-staging-v1-0-4eaf6e3c0942@nvidia.com

---
Alexandre Courbot (2):
      gpu: nova-core: gsp: cmdq: reduce visibility of gsp-level constants
      gpu: nova-core: gsp: take all the msgq layout values from Cmdq in MsgqTxHeader::new()

John Hubbard (9):
      gpu: nova-core: gsp: add the r000 queue element header
      gpu: nova-core: gsp: rename and move the static configuration type
      gpu: nova-core: gsp: return the static GPU configuration from boot
      gpu: nova-core: gsp: add the short name and GID to the GSP_INIT reply
      gpu: nova-core: gsp: logbuffer: add LogBuffers::init_arguments()
      gpu: nova-core: gsp: logbuffer: make LogBuffer generic over its size
      gpu: nova-core: gsp: logbuffer: add RetainedLogBuffers::is_empty()
      gpu: nova-core: gsp: compute the msgq entry offset in MsgqTxHeader::new()
      gpu: nova-core: firmware: tlv: add method to load the file referenced by a TLV

 drivers/gpu/nova-core/api.rs                     |   8 +-
 drivers/gpu/nova-core/firmware/gsp.rs            |  15 +-
 drivers/gpu/nova-core/firmware/tlv.rs            |  40 ++++-
 drivers/gpu/nova-core/gpu.rs                     |  36 ++--
 drivers/gpu/nova-core/gsp.rs                     |  70 +++++---
 drivers/gpu/nova-core/gsp/boot.rs                |  15 +-
 drivers/gpu/nova-core/gsp/cmdq.rs                |  27 +--
 drivers/gpu/nova-core/gsp/commands.rs            |  70 ++++++++
 drivers/gpu/nova-core/gsp/commands/rpc.rs        |  68 +-------
 drivers/gpu/nova-core/gsp/fw.rs                  | 204 +++++++++++++++++++++--
 drivers/gpu/nova-core/gsp/fw/commands.rs         |  23 +--
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs |  97 +++++++++++
 drivers/gpu/nova-core/gsp/logbuffer.rs           |  69 ++++++--
 drivers/gpu/nova-core/mctp.rs                    |  27 ++-
 14 files changed, 585 insertions(+), 184 deletions(-)
---
base-commit: abfb640b2374e26de8ff81d488c39d8254db538e
change-id: 20261127-nova-r000-staging-905c7f559e47

Best regards,
--  
Alexandre Courbot <acourbot@nvidia.com>

