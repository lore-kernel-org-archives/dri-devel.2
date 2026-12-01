Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED8A606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BIE34O6R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7112A10FB4E;
	Tue,  1 Dec 2026 17:40:35 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012042.outbound.protection.outlook.com [40.107.209.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD32110FB4E
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 17:40:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nKFsSGCjgFfmH/iqsQryodeWLlYzgKRvFrmHoc/lR1tk/Dn3s61BeCnpaLC1nqA7ZzjAUDCUVKkq9uHNY5RkJpdb4IxknV69RNhng8qhwI5c8LNIDj3ilRYcVqDXuObjaPaA2M3dpLRp5xCVjxGbvePxkEXThlmrOEOFY867nTiBHsUidDcluTYAqbXaeO/58XiBXUQVDNna2KRZ9PLjhhOMecQjx4qqa/7Ia02Pp3Ewyjs2lk1DU/qwn5rgMIH/Ctp7aqoeCB9Ylg8DuBDeUEWO+MFNWj9k6A/rrmDHZ3N+YTTcjPA07BJqQRW2k7QFGzXQ0iV/9rMhgiTgv4NTyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r6xBXxaCqvWI6D7VFwStWmoxtf0CLDy3lv2++cVyfhQ=;
 b=WvlKIwMAssIpsyanKJImX8/OXkPbcoS7Og13t3bD6t7OljuEMZhbMtsoRiBuyC+U86Dh+aB3QWVYMPoCJ0gMuMEQSj9qSjCoswCny0UMvv8Co+Nd6cFp4KmgvA83DSWDleFJxyl2pX12yjXDEQL0VS9/6MpUuKABSBgsnykzTDnjih6ArXmWMX8JcBrzvuwMVGIR86dcOl36NlmHTX5PcqFzZc+9spRg9cIL+mwBP9UUepV8fbD9wAYQEQfy557YKKzB1+klczoYADYWkKilZfNEhfOCxkjb2GnaG3VNCF0PzunUurVFSmZ497dxdGKGRinGL71SO8sDGWJHgKe5rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=quicinc.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r6xBXxaCqvWI6D7VFwStWmoxtf0CLDy3lv2++cVyfhQ=;
 b=BIE34O6R4sHnAO/3PKxgp2GDUh2KvlfxGvuMfn9J+TRCagLrWKvzYmjNpz7KECzuRQ/y7uzH2Ca6hBF4LFzXaWdtWO7emkm8cRM8FD2o2zUoHt+LaldTlswylx5TH3aw7lo3b6nLH1EsTilY7BdMxlFD9vbaYFhEuwM7lFcn1w0=
Received: from BN1PR13CA0004.namprd13.prod.outlook.com (2603:10b6:408:e2::9)
 by BL3PR12MB6619.namprd12.prod.outlook.com (2603:10b6:208:38e::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 17:40:20 +0000
Received: from BL2PEPF000352CA.namprd02.prod.outlook.com
 (2603:10b6:408:e2:cafe::3c) by BN1PR13CA0004.outlook.office365.com
 (2603:10b6:408:e2::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 17:40:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BL2PEPF000352CA.mail.protection.outlook.com (10.167.249.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 17:40:18 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 11:40:18 -0600
Received: from [172.19.71.207] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 11:40:18 -0600
Message-ID: <d9657bcb-2da0-14ac-63ee-0872f8c87c78@amd.com>
Date: Tue, 1 Dec 2026 09:40:17 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.11.0
Subject: Re: [PATCH V2 3/5] accel/amdxdna: Check mailbox message overflow
Content-Language: en-US
To: David Zhang <yidong.zhang@amd.com>, <quic_jhugo@quicinc.com>,
 <karol.wachowski@linux.intel.com>, <max.zhen@amd.com>, <ogabbay@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
CC: <sonal.santan@amd.com>, <mario.limonciello@amd.com>
References: <yidong.zhang@amd.com>
 <20261130225904.1103363-1-yidong.zhang@amd.com>
 <20261130225904.1103363-4-yidong.zhang@amd.com>
From: Lizhi Hou <lizhi.hou@amd.com>
In-Reply-To: <20261130225904.1103363-4-yidong.zhang@amd.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CA:EE_|BL3PR12MB6619:EE_
X-MS-Office365-Filtering-Correlation-Id: 2264cb56-d62f-47c7-3acc-08df4fd22ad2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|56012099006|10067099003|261028144727099003|261026121527099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: ILdviM4zyfFe/jZVpaWqux2uZ5r6x6c8JzSGQIz5dlRxQTwf/y5Fv87saxj48CK19GmQZuld+s9n3gGFPgw+gbmKs1imKFE+oWGJkRrNVi+mIz7R3v2/rUrmPTb+olXfciB9HE3lvk44wQIhmdfMa7mDMYxEG09jM4P3gDujzXMlx449HnRM6QwLdbEd9BCxVfbaVj7yz8DP6EKH2o4xQqIYf6rJ2sSn+hQJrI58OcgOtSkMGelsbDrCtVV2k2MgL8YWIV6TZ295pcG8DPRONrE97mVkaLNYqpiOIlfmOZdIjSZ1eMrOpl4G/OhbP/pGSEJGog9PosnTTVa8zWlgCAmZJFxmgbprG1TNnZapYshieVNMTBYO4bj0lc63p/9QvARXVao/MS905AKuMILS5WPWcJF3tus00q/HKwT1GM6p+6FNtLwNrdH3A5CMEXC0c31O0TCCxPxO5r/ubKrF5chZ0z9SP+NWx4I9ZsXDW4He0qWGMruaNMAoYw9aqNg4Vqd8lSDauOnqZBKsDMnX8XL99jKR2IGLi1efcNwR+2r14knWHEmS0RjQJCwWUA/Hf26wR978bPZVF97hjTMmhpGcavim0jSnsd2JRYG11lRA5viwbsalfRtn2/GDZhrykJp7er2qhMgRWA9DNs1urCgdOgXmBczmvv68ARQKtOGEJLuFuRbebwb0XIIPVVG66wkJSQ5f27dytsR8MSkSog==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4TNGSutPK7pCJ8s/GKxzMjof25xxLeXABfkbGRUg8ZC4ojU4vkr9FNV+XTYycWnY+4PGB2Ocqx704RQ9rUOcvTzIDsKAdviTEvjpOfxg9dKVFPqdU6uYsTvZFp+VgNPXIPVV7PzPOPz0Htphe3gCb7NQYUCPB7vRpqIu5xuyKTTNFbwY1DbOZUJgnJXaGkrZQm4xZOp2YmBjXP3rmjZGRRbaU0c37pP8MQ7zWuYzwR4uOneHl6Y+m0SqVIjZ4/gtBR7Y4ZOoFiU9AkhCBOZ4FeJdUB1usK/37nr5vsYnLvA6WkcpQqy4N1el0IVV8DYryEMjpBZ2qTo2ljnt3a0+1wGl/fUl/H76BEU/K9i8Uk2k1envdf9riuyLbdozT+8tEhW3NTgEgfi8lQjXCOwmGhKkBCAA+d9cg3acRX0vaa9+AflT1NxqVVW72qSJnZqk
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:40:18.9616 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2264cb56-d62f-47c7-3acc-08df4fd22ad2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352CA.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6619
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/30/26 14:59, David Zhang wrote:
> The message size is the firmware-supplied total_size plus the header
> size, computed in a u32. A total_size near U32_MAX wraps the sum to a
> small value that passes the ring buffer bounds checks, and the consumer
> is then called with the unchecked total_size.
>
> Reject the message when the addition overflows.

This is unnecessary. AMD signed off firmware should never return the 
invalid total_size.

Lizhi

>
> Signed-off-by: David Zhang <yidong.zhang@amd.com>
> ---
>   drivers/accel/amdxdna/amdxdna_mailbox.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/accel/amdxdna/amdxdna_mailbox.c b/drivers/accel/amdxdna/amdxdna_mailbox.c
> index c4701b2703d7..967f6f1eb764 100644
> --- a/drivers/accel/amdxdna/amdxdna_mailbox.c
> +++ b/drivers/accel/amdxdna/amdxdna_mailbox.c
> @@ -381,9 +381,9 @@ static int mailbox_get_msg(struct mailbox_channel *mb_chann)
>   		MB_WARN_ONCE(mb_chann, "Invalid total size 0x%x", header.total_size);
>   		return -EINVAL;
>   	}
> -	msg_size = sizeof(header) + header.total_size;
>   
> -	if (msg_size > ringbuf_size - head || msg_size > tail - head) {
> +	if (check_add_overflow(sizeof(header), header.total_size, &msg_size) ||
> +	    msg_size > ringbuf_size - head || msg_size > tail - head) {
>   		MB_WARN_ONCE(mb_chann, "Invalid message size %d, tail %d, head %d",
>   			     msg_size, tail, head);
>   		return -EINVAL;
