Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3E0606A684
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 15:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sToi9ed0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D621210EA1E;
	Sun, 29 Nov 2026 15:11:18 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010020.outbound.protection.outlook.com
 [52.101.193.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77E8E10EA1E
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 15:11:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FwNA8PP27x+htSTBvNkEO7skZso8Wx9BxcqVt0MQfk5CDPGrTDmBAWF6XGWadLROL+ao9BOWA/0l24XcpeMb69db9KV983+dJ8v2wkwjaC6vMlSDgxws8aZ3tGkdu5Nu+yBDkSyWX0ZW2ju2muiwisMWdku5wPqmqXPGrv6vfsQLddINtMr65fuERv5tD6uiE3Lu8YmxClUmLq/QLA5KvDA4I/JyJlb+1Xe6KTPVF/CFCXcBlHtTjrRkDal5IWBG2lBGxlCrHJ0FjB2/wLFNLOkIy9RWU4nJ7yPS2K/LZnuHFWr/CRsPAq2zpdoBAzRLTZU9G3VZtbzNcId5EnI2XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MOzT2G5hAmzKKVHlTOykAFqYm2F31OTBFRyaLoYrGOo=;
 b=UfK3XJBxuCnKy7zpg7YU5cDqJW4j6g9vr6ws6ZhVxH9GUuJLcOCcaaCbOBW72FJ/EBtxvsBOiLsDV1H0ouCjGv9mmvwy8s7FpJ34AK/sFdPCPRe6UExh8sGDF2Qu9fqQVnCgQPn0PQrscEKhrWoCHCdJHhF6iP9sPxd7+auo/lt7Aq9oXOnHlLhnR6DezUaOc/bbW1qTXHXElfeVzDfyfm7R8dp7eyp/hHrPhaNPA2PomdQSQsHh7hEqlutEU55POIK78AAuq8KtY/aiCclLBBCba6jRpN0t12WfM2IR71OEco74D/vHLJFiYc8fQzYy8FX5MLSN14gD0DzpUguk+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MOzT2G5hAmzKKVHlTOykAFqYm2F31OTBFRyaLoYrGOo=;
 b=sToi9ed078EKkl+6sPDAtJUpSrH0EqJyOOfuRnMOMpL7hhMFpAUyES7yDV4ZKdz0ns2gyNKqrDeqT1k+vI5ksIg6xPr+eJBB4IFv2nCMh1utugylLcLX+AhsoD1lb33tjahAo9Go4CztgUZ9kL9fhNM43QXLGjTY27BohnGAqrLxlKrV640jAkVy+zFzIXpUaZ+ELUUJcyXHY+4iNvY7BVBMWIGM3YU7kNA1b+ssYtySDq3KJnSvePE2OsbG09kKDqUi/Owg0BSIpu1/SuJ6NxPttu/w5fycEAQTk0x/NBIH3h+ry5xYyi8V25hfUozC1OTZ/Vh0qRmJKWbhrnydWw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by IA3PR12MB524589.namprd12.prod.outlook.com (2603:10b6:208:705::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 15:11:07 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Sun, 29 Nov 2026
 15:11:07 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Subject: [PATCH v2 00/11] gpu: nova-core: gsp: preparatory patches for the
 r000 firmware
Date: Mon, 30 Nov 2026 00:10:59 +0900
Message-Id: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf4XM2jHTyiO48j8Mi1oGGBNb02KjI
 f13AfcuT3LuuQtEDsIRzsUCgZNE8W4FfSjATsaNjNKvDJp0rZRu0PlkMBARxtmM4kZsqbLNUFU
 tlw2su2fgQd5789r9OL5ud7bzFtqMSeLsw2c/TWrz/vWTQsKSzVDzyVJb6otL0os5Wv+ALuf8B
 YzTWszFAAAA
X-Change-ID: 20261127-nova-r000-staging-905c7f559e47
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P301CA0054.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36b::14) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|IA3PR12MB524589:EE_
X-MS-Office365-Filtering-Correlation-Id: c75f7ffb-a83e-4053-933b-08df4e2afe7a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|10070799003|11063799006|6133799003|261009223027099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: VRUpZxybx0xuS+m7+C6JZqPzUl9b5JBmkWJuRnkUpdMutd0ydo3DgT1JEU3F9z2xWMjgWXlIwOicmipDRA0zFYFlg5+aoIwINpCfxMU7RnQ/rKNBmhbch9iypQz1a/VvYdDGCNUqC8YH/887V6rKDJ/gJrr8vr0IaaR4P/Trcx5b9wKsFOfmKdcF4q32qie/1FQksXkWKig5u4TZhlNEpkhz9ITX3pcOfP5FYI9aMKx2B36jU3aHpKNw2+sV7m1maFPdnxyrNoWW5rejKfCv/QwTptti+VlYu92F3aAImA0qNUUfJUKG9UXB3MwG+crNv56Q/d0GIhcMYxaJkvczHWuBCK4mhIfTUnGnjw9VhpzauYl+syOCumSuy87Iaue9j7Cd96shqE+c95BE7pFk7/xzGSX96JT89+9toTlBNLlYBoNeSSbcSfwczHErsjYRj6L+spmRCkuuDFU2Rmt13Q4hK+BKIXJqAHQ2VLtQbGtGSLJAzzBmkwBfauaratI+a+hn35Aiw2oBl2hY6iD77cIAHGTOhF+QXK2fS00rsCx3Rd7jBL3VNk2ogKlYxgQoC8+xzBGQZ+lI/jdelKtuAWbK7V5PqlB/nrB89uyOv7zYxXGtdnzDoAaVlovd5U8VGb8cmtUrdujh5oeGNnxFfhdED68D4d1hoBEz2sWC8SA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10070799003)(11063799006)(6133799003)(261009223027099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NWs0L2o2ZVFCV3lZc1N1Rm52NERLL1dmUkgyTjZ3VFp6UC9TanRwTDAzOGdF?=
 =?utf-8?B?OGoxZFYvVkVHZHdMb1lTem85aGFPcHVkTTVpY0w4UlgwdWw3RDBHTzNXVXBZ?=
 =?utf-8?B?RkNqWS9vdDVteGQ3WThHVHZnblA2NkFiUmREdnZTZGc0cWZhdUl2R056SWZB?=
 =?utf-8?B?SUtnWkp5b3NZNnhscTVwek5kVmJtN0hxYno3YzZRUEw0bXRIR21PeExEMnVa?=
 =?utf-8?B?UUhsUXhqT1ZaYTZ4ZnUyRUxTeTl5dmt0U0c1Z0pVY3MxMUE2MnBFMDhKR3RU?=
 =?utf-8?B?ckk1YzJ2azdrRmIrRCtYL3B0NXlnTmdpUFR4T2hPNzRuNzMxUkVsaTFsQisy?=
 =?utf-8?B?dVR3ZjY1N1hWOElKODN3NVJqcFVrZ0ROejRweWpoNW50NTlmdldnTXYwUjBE?=
 =?utf-8?B?UVErUG0vUjZXRlNmNmtySmlzdkthclFLRmNEWjE2Q3ozSExMQ0RYcndVK1Vj?=
 =?utf-8?B?Rk95VStySkI1Z2o3bmRMR0NFUFpVc2QzYUJiUzNGZDh3a3dtaldNblBmVVB5?=
 =?utf-8?B?Tko0b0NrZWVxMytVSEhLNkVSS3AyQUUvWDh6Mnp1alZjRzV6SHZDQU5HK3BE?=
 =?utf-8?B?NHVwNUUrcEhZNHdIRTNSSmptL0QraDdGbE85OG1RNm5sU2pmZ0VmR2V5ZWdk?=
 =?utf-8?B?ZGJmVTIrLzVEZmt0cmZMQnV1ZXRjTWNCdnYxUCtkREpRNXJuMzJtclQwOWpR?=
 =?utf-8?B?SkFjNjFhcW1zdHpVQ3YyWVNCMEZId2dJYzVQLzd6cStBWENkS3Q5WkxqTFZH?=
 =?utf-8?B?L1BFRmxGNGVUc1BCL0xmUXJKV3hUTHlhZHA2ZCtmaEY0UE5lZkQ0c01CRko2?=
 =?utf-8?B?WWR2ZVFucm95emE5QlJXd3BXYVBWdVdrQUhhRzlPVUZNUDFFWG1EcU5NeHZy?=
 =?utf-8?B?UWpCVWRlRzRtRnhiRE9XQTNGeGNEaEdpWUkrNWNodE0raWY3ZWowT2VxV3lN?=
 =?utf-8?B?K3Rnc0RBZjRzaGNrMkkzTVM2UE1pYWRqNWRlWjh5Z1JrSUNmN1N3Nzh1ZWJK?=
 =?utf-8?B?NHlPWGszQkpvbk1ucnRyVFBmakR3ZFFFQTd0eDkxczZOb1NxUWVyeXo0RldU?=
 =?utf-8?B?L1MzeEtrMnBSOS9MOW10d1AreTZzZVloc2UwOG96VVRiYkxYbDJGSEo0TGhn?=
 =?utf-8?B?cStKM1FWbDNFSTIyR2NiVlk1TVNoV3FhUzRjVWdqcytSZFI2SHlBclB5eCtn?=
 =?utf-8?B?cmRXSDlmdGNOMFNsSzhxcWgvTnVyVUkxUjEwNWY4RTdIaGRRRk01Q2Y4ZDNH?=
 =?utf-8?B?R04rUi9yTFlLdHo5NGxUcnVEb01tRXErSE9wdEJIZk1Yd3hmNkZGck5HQ2JF?=
 =?utf-8?B?c3N1K1NybWNERDc3bUE1UWFZUkxaR1d0ZGhxYXZDM3UxZyszMHg5aVBTTXV5?=
 =?utf-8?B?Uk02Qmp5dHd3dkF5R09NcWU5UnlWN2p1UlpIWnpiSC93Y1NDdU41VEN0cTRX?=
 =?utf-8?B?bkNZRDQxT3FjYnVXKzQ0RXRqMGJ0SzRwTTRrWUJqblVjMzY5WDRkYkRZYklL?=
 =?utf-8?B?RUNqUGFFdFZhVGs4RzNyZ045N2pJcXNQVEtGL1NXaDd6K0pPWVV2TUM4OTZK?=
 =?utf-8?B?WTVtcXg3czJBVXkyUmlzQWl4MWZpQklod2xRcWNxV2JkRDVMQUMyc1dwWG44?=
 =?utf-8?B?d3dNVHJ6dEtVVzluZjBKdGlwS3ZyaHFVVklmb2tad3VCMkxSelF5WEpSN3Z0?=
 =?utf-8?B?YksybUs3MFhnL1p1TittYmpSTGVROTBSOVN0VTJ2ZnV4d0tMVG92NzFnRXJR?=
 =?utf-8?B?QjdvWVhwcmwvSFNSRlJ1ZFpORmt5d28rakhjTUxGVDluOVhoQ25XbmpPUHFk?=
 =?utf-8?B?aktReTkvTDBaZHBGc24vS25LUFhHaEY5VmlMZHlNWTFtT0ljOXl5Zzl5UEFn?=
 =?utf-8?B?UlZCUURKTmZYclVmd042SDZ3V2VOZ2Z6VFJmYVd3REJvemlLL3dLTmFPdHNy?=
 =?utf-8?B?L1pLQ1lFTlVFSHkyenlrTUFpNWp2RkdpWGRWZUNSWjc0ZEdDWDBOcmVZMzlk?=
 =?utf-8?B?THp1LzVIWDRMM2Z3dzlhNE9ETzdwd0NodnpDQVZSQmY0WVcvaEdUb1dxa2J5?=
 =?utf-8?B?ZHNHSG9wYnpQRU13c0RYaUpnZ0JJL3VDY0hVYUNQN3FuUnF0UnJzcEhJekxp?=
 =?utf-8?B?R1luNWJqdHlZQStFaFBIK2E3Zkw4Q3JUcFMzV1cvVHFTT3g4ZmdaajEyUEw2?=
 =?utf-8?B?R2ptdzZOcnBDcGoxRWJMRzRuN0RTd2c1TWNsR0dNemxTYXpNUUJvR1JtL0xp?=
 =?utf-8?B?c05GbHhLQ0RTcG50OElpZDVKc3FNbmNxaDhCUVBtWGlWQ0xMclZqYlhCNHpC?=
 =?utf-8?B?ZU5ENitqRFJXQlhqTGRUWHdrQnZyRHNxWUdmU1h6S2FQVW5pOGpPUWpkZWcr?=
 =?utf-8?Q?ZRe/F/WmXu2dTNBVB0c1USBkhOgKULH89WILmYbMHqkuK?=
X-MS-Exchange-AntiSpam-MessageData-1: rwA3Kbi4sVqeEQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c75f7ffb-a83e-4053-933b-08df4e2afe7a
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 15:11:07.6401 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5f4QjcGmKCl75nOtCUiiQy3G7cFiuK0h4qukFac5YtkwWugP1f0Tv4DeJu2p7+2KqR6Wth4XXEfhCwc2//E6yw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB524589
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

There are two runtime changes: patch 3 queries the static configuration
at the end of the boot sequence instead of after it, and patch 11 fails
with ENODATA if the size given by the TLV is zero.

The patches were reworked since v3 (patch 2 also moves the type,
patches 4, 8 and 10 are new, patches 5 to 7 are a split of the log
buffers patch), so Timur's Reviewed-by on v3 is not carried.

Based on drm-rust-next.

[1] https://lore.kernel.org/20260918010719.1176945-1-jhubbard@nvidia.com
[2] https://lore.kernel.org/20261117-msgelement-v1-1-b918ffae5e7b@nvidia.com

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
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
 drivers/gpu/nova-core/gsp.rs                     |  27 ++-
 drivers/gpu/nova-core/gsp/boot.rs                |  15 +-
 drivers/gpu/nova-core/gsp/cmdq.rs                |  27 +--
 drivers/gpu/nova-core/gsp/commands.rs            |  70 ++++++++
 drivers/gpu/nova-core/gsp/commands/rpc.rs        |  68 +-------
 drivers/gpu/nova-core/gsp/fw.rs                  | 210 +++++++++++++++++++++--
 drivers/gpu/nova-core/gsp/fw/commands.rs         |  23 +--
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs |  97 +++++++++++
 drivers/gpu/nova-core/gsp/logbuffer.rs           |  78 +++++++--
 drivers/gpu/nova-core/mctp.rs                    |  27 ++-
 14 files changed, 566 insertions(+), 175 deletions(-)
---
base-commit: abfb640b2374e26de8ff81d488c39d8254db538e
change-id: 20261127-nova-r000-staging-905c7f559e47

Best regards,
--  
Alexandre Courbot <acourbot@nvidia.com>

