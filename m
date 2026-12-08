Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F1A606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IQGi9hiu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D45510E4B6;
	Tue,  8 Dec 2026 08:16:13 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010064.outbound.protection.outlook.com [52.101.201.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F20F10F804
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 08:16:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kLYXj+TVxW1GS6uvGFTDZHITTdC9gT5G2jY777W5IQcMm4AaKS0XrFEXy30l214FY8Jd1MNqnpduwl44XUvcaOismym6lsa02n4uhi9gcL5rw1Z/eYkE+UTt6zI1P/RE+wGjL20Jtxb6KtcstctRSahPC2SsjsQ+TJ6iVpoYoji2g9HNmLUozjkJ2sZ2Cz7U4YSaFnF1KA1gNX4yJgukdRuj78/jBuZwGIpByK0ObKTdsi1WJ+FjrDai0j8IS+bmxr7anz5mGPSp/nVznKAOOfhX76wmzSpFT3a31o7He3Nf7xtFjaTrCWGf80yJvSdl7+2vGiedEUTmeju5v/EMMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oednZDi5YBWtlmjSoK4nUfEI+H9dUS+cpDKML6wnVMA=;
 b=HZZznsN44S7nJYkuA+Bsgqrpv2gxxRQCbx5qZR7EKaIOeT7XgDlujgiC9g3pjEQDdEs7CalNQ2dP1WqoRy/H4Wq+hS1m0TnjBV5yaqwYab6AEmci6ICRLrK6pO5lBnWOGjqYyPYDEg5Am11QNIGgOMGdCv5au9D+Xp1+Bc4gvluE19aHh9DGyzZf9pSr+89J3EIeiALbLik5y/Q3v5EsXmUGL0qzjG4zT8mbkf0/7fiVMWCifaP+6BUmcgepj3sfQJRJtGB+lP0tbGTPE8vkCMq8CGmjx1hhUQLxDmcqNDJEN515OrGtuoV4Q0p1jdPz7MhYqR8TXhfspPtPUJTImA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oednZDi5YBWtlmjSoK4nUfEI+H9dUS+cpDKML6wnVMA=;
 b=IQGi9hiuN6eGRsQiVpY4npKeaV37mSjc/lL+dt7H2ijMHk/wEKsSepm0Cu0z1FzZSFZ68mKul639+r/pW3kPa/U3G//fkj9l3TelCwmULrcrMXzIt1jajwrBzULRLSNEmKMV8oSlF55gseSxHZtK6q5F4KDGdVcKu3qNWz8ExhnicmEIFVV5KKJzwaNQiLpTOgkHj3ZJ3q7Q9dHLKQ852/2McAlOYCQNeBwA1K2EBoMWXGGfixvVwjgPC2NlxtbqW3iwAmjbFi4Wya003ojYM7SJM1dduZ9dGRG6jtK5xFnqbHIH2hM2SfIet+WAzoC+DfQfgwzYAEpBh+OCpI3BnA==
Received: from CH2PR07CA0038.namprd07.prod.outlook.com (2603:10b6:610:5b::12)
 by SA3PR12MB203704.namprd12.prod.outlook.com (2603:10b6:806:517::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 08:16:02 +0000
Received: from CH01EPF000BE942.namprd02.prod.outlook.com
 (2603:10b6:610:5b:cafe::a1) by CH2PR07CA0038.outlook.office365.com
 (2603:10b6:610:5b::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 08:16:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161)
 smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CH01EPF000BE942.mail.protection.outlook.com (10.167.244.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 08:16:01 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 00:15:43 -0800
Received: from [10.125.206.238] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 00:15:40 -0800
Message-ID: <6955ea0e-fe3a-4618-bc1c-679f7bac03a0@nvidia.com>
Date: Tue, 8 Dec 2026 10:15:36 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/9] vfio/virtio: Release vfio-pci-core state when
 legacy I/O setup fails
To: <mhonap@nvidia.com>, <jgg@ziepe.ca>, <sumit.semwal@linaro.org>, "Alex
 Williamson" <alex@shazbot.org>
CC: <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-2-mhonap@nvidia.com>
Content-Language: en-US
From: Yishai Hadas <yishaih@nvidia.com>
In-Reply-To: <20261206123843.1727988-2-mhonap@nvidia.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE942:EE_|SA3PR12MB203704:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b0d7239-8df2-4490-d2a9-08df55037f69
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261022105027099003|261022075727099003|261021123027099003|261102123227099003|261026121527099003|261028144727099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: MN/VirPGTqOfSy9dwHIgkYmObSiYKrHqz24WYpvdpXe4WM4wFMwlsLDcOtVsYUo55WLIH7D7bu9RyDmNyMNUIDNDjCVVURjvUJx0dmFCrSwMNPxYf5It2izMqjgllNjIrIMUnm25LU/5MzegWF1frgraQfIBRGXQjIteiEuzT9xQBCsG/UyDrsljCCe04T0J2MpJoYZ6r7OzwWP7oXsjqjOX282C5yaSyDvGNg0HyuMExqqqFdffMsxj9B95qH/XTmf9I8ThPdlxUDtkbkOwlGPOGHoJXjiFJxPFuictS+YBtm4cavoFLCuzbO/tUiLsMwa3dnA3zYW0Jic1odxugu81ovO+VgSlq9XvafnwDOvYvKvCnPrHKPn+HXUxCalosbCbfxsuBrISEwJNu4Z88LrTb8CvRpI9TtlWxJZiWI6V6COlgtRCtb/Kx8IRjk0IoAE55yfiP6KlFfGYzPVKXKBWUVu4CyhQ4Fy3KjRSgJGfpVPd7dla0Y0Pm88S07owlopVhAuynU2zzz4dqvrMu1XLpDrQeQv7c5FYM20dtnKYxhldY1jQUqGZ9VkSmXZclOlYZGDfHwgw8JTHrdfIV08vtxZ7bKsqy9tdzQaSWA7NmuK+UDceapVsLFKBvUJOIipMnwlRbqwXPiGt6Vnzw5oM7xlYE+HRv7URst4vgUaNCnp7L6zEupyIZQ2CxrLUKeZe+8j1ofk0gj9pp/cljA==
X-Forefront-Antispam-Report: CIP:216.228.117.161; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mail.nvidia.com; PTR:dc6edge2.nvidia.com; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261022075727099003)(261021123027099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SUZEAS08+8YNRGt8H/robtm5XGccvtBFFiEfgfp3QTRq/JNMlYaH8spwQU51IN4fTDoXzLfMnqBMPfz2zolHeRuqchzO21h/3kz1tW4+6CfjdHOoQCko3rI/mj7q/VWQHoqZeCval8vrDQYPf+LHpbwD61csoWKZsTZKmeAWEDg9I85RE7nhxyknqzShjIDtQ7I9KL8gDjfmEPdi1gca11ADg+sFnaJv9b8SUaFGRnyKI6lKLlScc4iXcAPzgGvMQOyciEywoNbF3aG9imVBndS2Mg3pwNdjSjJjTa+9P2FbksknfyjUDMKxPKi2bO0W+FOUTA4aC+97IT5V31r8xdLbzeVsvZYtSWu8EVDmJtfUdE/BaspDY4DVZsdtRZ0QsKRq69HsRKneuSQ1mFHifOpsmY/1COTCL9atD6RJzmVOu2jRKiOkjST1T9UEBFa3
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:16:01.9384 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b0d7239-8df2-4490-d2a9-08df55037f69
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a; Ip=[216.228.117.161];
 Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE942.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB203704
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 06/12/2026 14:38, mhonap@nvidia.com wrote:
> From: Manish Honap <mhonap@nvidia.com>
> 
> virtiovf_pci_init_device() returns the error of
> virtiovf_init_legacy_io() without undoing vfio_pci_core_init_dev(), and
> vfio_init_device() does not call .release when .init fails, so the
> mutexes vfio_pci_core_init_dev() initialized are never destroyed.
> 

Skipping mutex_destroy() here has no real effect, as the device is freed 
right after .init fails. vfio_pci_core_init_dev() itself doesn't destroy 
its mutexes on error either. So this is more of a cleanup, and we can 
consider dropping the Fixes tag.

Reviewed-by: Yishai Hadas <yishaih@nvidia.com>

> Call vfio_pci_core_release_dev() on that error.
> 
> Fixes: eb61eca0e8c3 ("vfio/virtio: Introduce a vfio driver over virtio devices")
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>   drivers/vfio/pci/virtio/main.c | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/vfio/pci/virtio/main.c b/drivers/vfio/pci/virtio/main.c
> index 123ff5193812..f1ca774889f8 100644
> --- a/drivers/vfio/pci/virtio/main.c
> +++ b/drivers/vfio/pci/virtio/main.c
> @@ -69,7 +69,10 @@ static int virtiovf_pci_init_device(struct vfio_device *core_vdev)
>   	 * The vfio_device_ops.init() callback is set to virtiovf_pci_init_device()
>   	 * only when legacy I/O is supported. Now, let's initialize it.
>   	 */
> -	return virtiovf_init_legacy_io(virtvdev);
> +	ret = virtiovf_init_legacy_io(virtvdev);
> +	if (ret)
> +		vfio_pci_core_release_dev(core_vdev);
> +	return ret;
>   }
>   #endif
>  
