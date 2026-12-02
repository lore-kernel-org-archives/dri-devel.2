Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC7D606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 19:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XYDGKhGg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30B6E10EA49;
	Wed,  2 Dec 2026 19:28:18 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010071.outbound.protection.outlook.com
 [52.101.193.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA31B10EA49
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 19:28:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xVPGvOkLTtT971/vufycUA0/eC6yruui9Ly095ScuWHLukGK8Ku84vcm6K2kEGapN+qxhuGDTbmZe8HXn84KCQZNSd9n6rz6JFpgbilNJzW07qpqaTCBgAipTp2miDgVIbJk12ObOXkbNcUgdfgzjMLM76AuGFl/D8e2075jPOJsBtZD+ys5HQeUSzqqUpyBruQIRYl15CmN+HmdqjS1dbGgMxKQCvuscjU/OfcEes2fE58awaP50HEYGg3eEXqWtYQXTz81Ml1rhwlfmS5vwbOREGIuJbm4OCKpsEvoupYcvjf752ftZp3IwUKG8kqViuV4npZLdomZIyp5hzUkVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9sUeQR02bA6f9GN8W2i+8lH4StA1wz0z8dBAH9MDp9s=;
 b=S57RDsXIjsqBWm1xJouZ68JMNA5jtXBCL5qLXXZlTuPlethSlCM31QVo/8/sl67TNkXc/zC4FadmPRkt0faQCbDGltud4qWeHEUEhfLddcAGA1ZLk+E6B5TnYMwxsBNYQFf4F3cqpil2AT4+QPmMzFGGdQFw9LML+ionJCqajOD5hD5C72UO7RxFyBPBtjhIafInxqAQ6S5ZW7TXGtc8MPWZaOaTmYuvdglEDSDcWfyZVwvd4z6Ys5K8eGyoqWevule04Aqn9q7XFa+PNTVywWVE1wEv62LBSxZoRRya4mTP33kdqVtZod6TcZlvWDtbu1oviqIRq6Wrs6YV7w+JJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=quicinc.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9sUeQR02bA6f9GN8W2i+8lH4StA1wz0z8dBAH9MDp9s=;
 b=XYDGKhGg4rODE2UrMi7pDCi0akHnmsN6dT1jtg89Wce2FL1xdHeZ00VfuVNiV0XTbV+PwGEiH0MeB0VfKZm4wrqTSOTGsYLpe7r0w/mNAGu5nLmFEsYod8xkYYdWQvKaEGI1h5dHPkqdMnRA4esfmjPma80JH7+Dc5MVEY5A4iY=
Received: from PH8PR05CA0024.namprd05.prod.outlook.com (2603:10b6:510:2cc::12)
 by MW4PR12MB5625.namprd12.prod.outlook.com (2603:10b6:303:168::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 19:28:04 +0000
Received: from CY6PEPF0000004C.namprd03.prod.outlook.com
 (2603:10b6:510:2cc:cafe::63) by PH8PR05CA0024.outlook.office365.com
 (2603:10b6:510:2cc::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.4 via Frontend Transport; Wed, 2
 Dec 2026 19:28:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY6PEPF0000004C.mail.protection.outlook.com (10.167.247.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Wed, 2 Dec 2026 19:28:00 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 13:27:59 -0600
Received: from [172.19.71.207] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 13:27:58 -0600
Message-ID: <dfbe17a4-c046-07d8-9dbb-68fa7a7519f4@amd.com>
Date: Wed, 2 Dec 2026 11:27:58 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [PATCH V2 0/5] accel/amdxdna: Add AIE4 async events and TDR
Content-Language: en-US
To: David Zhang <yidong.zhang@amd.com>, <quic_jhugo@quicinc.com>,
 <karol.wachowski@linux.intel.com>, <max.zhen@amd.com>, <ogabbay@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
CC: <sonal.santan@amd.com>, <mario.limonciello@amd.com>
References: <yidong.zhang@amd.com>
 <20261130225904.1103363-1-yidong.zhang@amd.com>
From: Lizhi Hou <lizhi.hou@amd.com>
In-Reply-To: <20261130225904.1103363-1-yidong.zhang@amd.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY6PEPF0000004C:EE_|MW4PR12MB5625:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f4f3383-a561-469c-92e0-08df50aa6061
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|1800799024|23010399003|376014|56012099006|10067099003|261026140227099003|261021121427099003|261028144727099003|261022105027099003|261021123027099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: seqPSZ5q7ntL92hsiwtagnwEHkLTyGLcpZ9L28vAC6y9vZSSsxRxEIXUq9962qIvSmdajWYiXdcYqHfyeAR3Tl1pAUTX85t16ElbhQGPu94dcJeMOrf2Le8GxsTGwvsUkFepGp73sS25k66xwdhjCgCHTPNvYHVqbXuHx+93QNB+titHY/CWxJw5qCY+q48KXvp7VJkLDsEJJLafmzBBjXFQEh6yQjl2EFAx9P0DzQL3et3mA/GLYyyr8hmsIY7/RFFqjQNC1RgKf1xbIBYYWlDymu8JKQbCLnQJsbKP71k1ndZpsHK0PyVYcmWcIOX14uWovsXHvpqP4oy60r2x39c4NRT4Dv3WW9Z1rfyqHuKfRoZLQ9zxNtyI+4QK2xgiyyku6eoWSWbSPPlIeeT/l7nTI/C1xTmF3pwsl1hmA1skS68KCrStz8mj0z9reRx6WhGfYMkXnYi5fwCk3OcziTWKhoa4E0Y96tqMJr9q+BaCYb6Nc7pAq1ZB/hYoxq0msJC9fMH448vSbdXcEgVxH0zjun1vXhayURzzjTuUdzBbhPznSOluFymVLAQRMBfUDeKYNn9CAies28zpi1HZwdnAd13QjjA90MNCKkdWDnT+JVFxJpraYvFP9NJ0G5t2apqPcHM6U78XNiTBr69wn743xbGC/A2NW2kY738l8+0U8wzgAl8Z0Jf+xZGICEa4cwAkqHvr/KHEcmdVKAHcRA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(1800799024)(23010399003)(376014)(56012099006)(10067099003)(261026140227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261021123027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1jRJ7XDlthl5QGvmEFTlSr4T9PeuEbLAZTUpKHfsckGnHJGbhmhqJcV+v4o+i9qkXFZ9sQsOIpMTjZ9S6yP1CwTG5tkQlQpuGX3DNsXUm1xNrTsRAMb8JP7BwfGO7OOyKk2PsHAONh7VZOUbXL8Bh1lBRH+EvtWahAjPfY5/gMkLjlwqwpiFkPhRKLJZ67/MU5IoJBEqx1Wddlt2MD9yHCkmuxoiDrCICeSCkZqDKszJ7pAH2O2izhts7ymiNNQcMIMUJPThEE/IH3hl5MOqxH6mnRycRkem3LQOgAjgWJ9oWA6Qzp2Qk6RM8H+WIylXDyr86adgr0MzETC/BSrxPk/13EQ3X0spiAcpgfjReB5wh5ZFvhJABP37ARACQ3En320ggKnSLflJ4zPMNyR7BSEmFXLxn+yHn5yHkCBbBIO9B4e/8G2MurN468szdrLH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:28:00.0697 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f4f3383-a561-469c-92e0-08df50aa6061
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY6PEPF0000004C.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5625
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied 1,2,4,5 to drm-misc-next

On 11/30/26 14:58, David Zhang wrote:
> This series adds AIE4 async event handling and timeout detection and
> recovery (TDR) for AIE4 hardware contexts.
>
> - Register AIE4 async event buffers with firmware.
> - Check mailbox message overflow.
> - Reset an AIE4 context on a context error reported by firmware, and
>    keep the last one for the last async error query.
> - Handle AIE4 firmware notifications, which report the context errors
>    that have no async event buffer, including all errors on a VF.
> - Recover hung AIE4 contexts, detected the way AIE2 detects TDR;
>    raise the job timeout to 10s.
>
> Changes in V2:
> - Add patch 3 to check mailbox message overflow.
> - Rebase on drm-misc-next.
>
> This series applies on top of drm-misc-next.
>
> David Zhang (4):
>    accel/amdxdna: Add AIE4 async event buffers
>    accel/amdxdna: Add AIE4 context recovery
>    accel/amdxdna: Check mailbox message overflow
>    accel/amdxdna: Recover hung AIE4 contexts
>
> Nishad Saraf (1):
>    accel/amdxdna: Handle AIE4 firmware notifications
>
>   drivers/accel/amdxdna/Makefile          |   1 +
>   drivers/accel/amdxdna/aie4_ctx.c        | 310 ++++++++++---
>   drivers/accel/amdxdna/aie4_error.c      | 560 ++++++++++++++++++++++++
>   drivers/accel/amdxdna/aie4_message.c    |  59 ++-
>   drivers/accel/amdxdna/aie4_msg_priv.h   | 111 +++++
>   drivers/accel/amdxdna/aie4_pci.c        | 162 ++++---
>   drivers/accel/amdxdna/aie4_pci.h        |  69 ++-
>   drivers/accel/amdxdna/amdxdna_ctx.h     |   1 +
>   drivers/accel/amdxdna/amdxdna_error.h   |  10 +
>   drivers/accel/amdxdna/amdxdna_mailbox.c |  22 +-
>   drivers/accel/amdxdna/amdxdna_mailbox.h |  17 +
>   11 files changed, 1183 insertions(+), 139 deletions(-)
>   create mode 100644 drivers/accel/amdxdna/aie4_error.c
>
>
> base-commit: 89e6c97edc99949b51aad91072caf61b07bfde66
