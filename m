Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F32606A32E
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SvUbjCnG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F317F10EC51;
	Wed,  9 Dec 2026 19:07:09 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011054.outbound.protection.outlook.com [40.107.208.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EEDC410EC51
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 19:07:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ELWDIequIjP7o4msGRX5Fua4l3deoYvGRa/NV3zcpljZ4PR2siCiFETVtbUogvynD0cKkP8HX1aGheZSiA/dHx3HMPqEn1Vkg1cDOua52r7qyiuu3EhmCgIUbhC/lmCh7R3LV4xVyMy9jcGpMwmdGKjvYYaWaj2Cats88zdwoBpmOf4002+lmYOSqJYjjVv49DaiPYmOcBafjnq86amx/G9GgRYiY8HJIrM29c71GcMz2zhSbS+fTbp8U3eXDim58vqzy1uYjTj/xBWuQhcqvWrm/wYXgYyb7EqeMBvmeNSeDC5/ctIJv/Rv4aWzAlFPaxFMIjkgICLwEI6L88EV4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nWXUMnXl2bl3hBsgYYXE+GlRi3sEzsSoDWoCLqeEDsc=;
 b=Pk97dLUQi4S3ylswUVi15N8cMtZdhKvKJw8PbvROf4mz1ldxHkocXBDklIs/0tKZSakm3GQRc0XWaY7u2omrHGPAqpZZcZEZ27waDYTiLEasa8lqjHEsiOnEMN9mDH15KDpolfbkWVdE6iiWAzACIR95JhVNlb3jVnLPW6NcQOJJ6BfMgeegHqSGFaeer6iuhusfVs+gUFw9Fg2qVDVmwyJ+jFFX+dkkX10Uv9UJ5ZK9XijzAvhv2Yu9OE31KlZJHiWvEzgQ5dnf6Iv18ARp3uarh3fz1cxKNzAlFqeyE5QTfjdMK0HOaoCr93Fd7OCyusGX2DwTkTvNvNK4TFwEmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nWXUMnXl2bl3hBsgYYXE+GlRi3sEzsSoDWoCLqeEDsc=;
 b=SvUbjCnGTJOHrN0jF+F4dVuea5x5L4peMN5ztHQ5EFxURIqESzIl7XJV+MpVwmswlgzU0dLSJIAUMGhLr6pKI4uJ9Oqb/lCUBWtlfABboFA2hL2H/bLx94MG/Do/xVQgSu4Fm9FQNWX6LN72BMDSsMtx8dCYeUpEE+talaeujH8=
Received: from BN0PR07CA0028.namprd07.prod.outlook.com (2603:10b6:408:141::27)
 by PH0PR12MB8125.namprd12.prod.outlook.com (2603:10b6:510:293::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:06:57 +0000
Received: from BN7PEPF00000091.namprd03.prod.outlook.com
 (2603:10b6:408:141:cafe::4) by BN0PR07CA0028.outlook.office365.com
 (2603:10b6:408:141::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:06:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN7PEPF00000091.mail.protection.outlook.com (10.167.245.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:06:57 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:06:57 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:06:57 -0600
Received: from [172.19.71.207] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 13:06:56 -0600
Message-ID: <f1fa2592-c531-9708-c7fe-b48822fc9843@amd.com>
Date: Wed, 9 Dec 2026 11:06:56 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [PATCH RFC 0/2] accel/amdxdna: Limit cross-process queries to
 CAP_PERFMON
Content-Language: en-US
To: <shyckless@gmail.com>, <ogabbay@kernel.org>, <mamin506@gmail.com>
CC: <superm1@kernel.org>, <linux-kernel@vger.kernel.org>, <max.zhen@amd.com>, 
 <dri-devel@lists.freedesktop.org>
References: <20261209-amdxdna-query-perm-v1-0-1eef72bd1564@gmail.com>
From: Lizhi Hou <lizhi.hou@amd.com>
In-Reply-To: <20261209-amdxdna-query-perm-v1-0-1eef72bd1564@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000091:EE_|PH0PR12MB8125:EE_
X-MS-Office365-Filtering-Correlation-Id: 5890e957-cb93-4901-a24a-08df562798c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|11063799006|6133799003|261009223027099003|261021121427099003|261021123027099003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: vq7+S4DmUkqunmGd0U9dC2RhwnOZGFAPUfgNmQt56Y+828twUODtuj40g9wGikuK+XSc0mDG0maAqFVyIt2rBWMMJ6HJjMWyszfRODaa5w7aOq39m90OuKB2XoWZ34NyMYUVZsvvCIXYEDm1fq7lG+5DpjVvhSSBQO571azxO90qCyO1SflRGoNMd32dqWkyvHAQdgxhCizCJEGgfEKif4CwVPcy1pzCvDWy6WKY3X4duRkgyOga1yUq4iQa7iB06qrLdllNbZtZ5mLxlEgS0B+6Yb7oQ+BIow28DMdgrh8b/xyiKWbllzIUsSGWcBTS1uujJSKlqkM10mSQh9YG9l3PoX6kYXryuhBR3lBdSm6nUSJRZ4OqQBuu0GGW4RqCguiYoqeXxDVrb97smmNQs4HtliOXII7pJoQ3ffq3/F3QPB+dy6u0Jig9PtrijvIHH7uy1Y/YR+y5UNzxZEdmL8YwtjkEThAbxRAX17beJRg1cBspXzpTRZLHPbXtH/vD9nPyZDj1eVcRfLijznctr20mLRMLaD0WYpCwE11B820JldD8cAWY1c981nKS/M5Wv9hs5E7LgeDRSg0frmpspTdmlTfK1Dg4GPQ0PlOgdG8tP0MpZDVVBcphTt10DE+QqyEEDjJU4aH5OAyn7KWKlATXPBlBfIMfURq7dK/KbtvaSzYoYEhwK2Vc78SzFXzUf3olt1ImVIXeDH5PvT2esA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: knV4J4ASW4G7SV1yQ8en/8gLOsKS9rAbOX19dzyH/sVI0j2DxNR0D0hurCZ0fLOY+XQWakdOSGXgP/UjYR3o9IjtpUpLP1C9+uReSVPOFxMB8WkMTGehg/uQB/035sGixBdvg6oVClhzJirmQ3LuARcIXrYwmy7R9XkrzY7mrS2z575kWQQRJPROE+j5PfSBaQVqSeqixneTO4/sgCYyiJf4gVZnlow/5O3HEXs4tTFlpjr5lbRoul6eKCkZSy0o5JWx5dDLTig8eHsn8vE4tkm5/ERkP0jsu79L8YCbXvjxGMgTm9a/c4SjIkVMtop/Ln4JOUeftMsPMagqepwjgno8jlIMwiTeFfnFkhH62gF+D3EeG80cAhhmqCUmVPeVyYOCreGlsWxkrUD+iB2/nhWAGY9h6DKVapF1jLE7nsn8Wacx1CXKXtoPSVnzaLB1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:06:57.6146 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5890e957-cb93-4901-a24a-08df562798c3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF00000091.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8125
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/8/26 22:36, Suyuan Wang via B4 Relay wrote:
> The hardware context queries and the BO usage query of amdxdna return
> data about every process that uses the NPU to any user who can open the
> accel node: PIDs, command counters, PASIDs, heap and BO memory use, QoS
> settings and firmware error state with program counters.
>
> These patches limit the data about other processes to callers with
> CAP_PERFMON or CAP_SYS_ADMIN. Other callers only get the data of their
> own process. The caller's process is compared through drm_file->pid
> rather than client->pid, which is fixed at open time and can be wrong
> for inherited or passed file descriptors and after PID reuse.

Thanks a lot for providing the patches. We already fixed this in out 
tree driver.

https://github.com/amd/xdna-driver/blob/main/drivers/accel/amdxdna/amdxdna_drv.h#L350

We are working on upstream it.


Lizhi

>
> I'm sending this as an RFC because it changes what existing tools see.
> The XRT SHIM uses these queries for its hardware context and memory
> usage reports. Unprivileged monitoring processes will no longer see
> contexts owned by other processes, including those of the same user,
> and a report may then say that no hardware contexts are running while
> other processes use the NPU. Privileged queries keep the full device
> view. If you would rather allow the same user, or keep the queries open
> and limit only some of the fields, I can change that.
>
> Found by code inspection. Compile tested on x86_64 (W=1 and sparse, no
> new warnings); I don't have a Ryzen AI NPU, so this is not tested on
> hardware.
>
> ---
> Suyuan Wang (2):
>        accel/amdxdna: Only show other processes' hardware contexts with CAP_PERFMON
>        accel/amdxdna: Don't report another process's BO usage without CAP_PERFMON
>
>   drivers/accel/amdxdna/aie2_pci.c        | 11 +++++++++++
>   drivers/accel/amdxdna/amdxdna_gem.c     |  9 ++++++++-
>   drivers/accel/amdxdna/amdxdna_pci_drv.c |  4 +++-
>   drivers/accel/amdxdna/amdxdna_pci_drv.h | 14 ++++++++++++++
>   include/uapi/drm/amdxdna_accel.h        |  8 ++++++--
>   5 files changed, 42 insertions(+), 4 deletions(-)
>
>
