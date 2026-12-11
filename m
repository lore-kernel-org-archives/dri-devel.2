Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA52606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=QxB3aJnj;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=QxB3aJnj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0486F11350C;
	Fri, 11 Dec 2026 16:08:22 +0000 (UTC)
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazon11010040.outbound.protection.outlook.com [52.101.69.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95294113505
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:08:08 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=h3+1g4LzbvQnrGq3lMXL2DsQK37lFqQcw6Hp3U7xHr2ZZKtE+7ZEpe9XvDBTno5YyibKuNq20NKKHCBfC4MRXuCtZZvpBk3iCEfuDivL38GoCsWhQPYbHnc1uJbB/YtCc2DEAW8BfJAcwbVr+rsOe2ahJp5M1zobM/08IGOz7tlIzMIzT8FJSAlavuYPg0/i8GHtLL8QORD1VbzNzmwiEOiK5ajWAVxiegtu5nBOY2LcU/1W4Lpysa4XFpxtAsx9fjYOdoVOZ/c+LrmeVPdAOU9X4PHT4cCGpCxubT6Qcfxjfzh6vvBGRNI2fKTdsMkUgWLNB7tXbRZPkeJJpAc9iQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ut6K2NK4mY+LzGOVLaQIi2kG01UWfl+N4mbvJjW+sNY=;
 b=jOxgecn6FF/S0bPjBvJbU/CQLX7Of42ZfERATdnNmA2rmzWApD/1Kcw9cRXitLoqXcqWGMgYhBMCUPAmBTHcIo3ahE3cdUP46t7Abv4QHUJfqITfW7KLWhPrG1VDmyB4I9OAdLNZARFoY9Ws00+tByaDruEejlEwwcaBE1unkFu9WIUvQjnYLokJmmGrvdYA20+uAQ9THsnD5bK7hnxpipJBjuQ0bCeyweC3kutCeaimbHlovBXKDis/1yzCvWuTa86JqpYnRJhfhQSax0rjfdYM2d3A7pz4Ou8rUmGNvU2Ez7JocmDnMSRwksDM0Qfzq0UQyth30/f3xc0UllXYng==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ut6K2NK4mY+LzGOVLaQIi2kG01UWfl+N4mbvJjW+sNY=;
 b=QxB3aJnjk3nMQyj/kMl0UO/dCaFpYKn4Rx+tmIfLQhlX4HgaaX7OIW/QxJg6U2W4pEnXxrlz9sSpY17jmdpySO0koT+nkDdflp3oQ82FmYPRIX3haM9RHUZxyPLC61wbA7AfoWleGi6nru2+pDybVPAFI4KarsxzmbmWhNVEgM4=
Received: from DU2PR04CA0281.eurprd04.prod.outlook.com (2603:10a6:10:28c::16)
 by GV2PR08MB929523.eurprd08.prod.outlook.com (2603:10a6:150:38a::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Fri, 11 Dec
 2026 16:08:00 +0000
Received: from DU2PEPF00028CFC.eurprd03.prod.outlook.com
 (2603:10a6:10:28c:cafe::11) by DU2PR04CA0281.outlook.office365.com
 (2603:10a6:10:28c::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 16:08:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028CFC.mail.protection.outlook.com (10.167.242.180) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:07:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VNRyRcdIeVsGQ61bwEwRt7fKNNYFX+XxtZILK+dE71kCPWGSGaBPIP8yiig7augLLfwzBCg0R99nSykP9pVvvO29YmUqe6ZbHm1lMcXwFdA8DDXLZW1KYmftV8z5uSyKNZsC3YKd4ojaFFp7Hbn9++6A9HpAI1dQwZilf0xlPzwIT6ZkDHIP3DEIiTiXLS5uf4XyzjQh7YlYaX4PvqdoPKSIfqQMuUZRiPXhw1TtWk9RZvmK8kecvaVHQImQd3HNgVdJOLoN/XR/0bRIvPWAy9RSDiJGRDtBIEKR8MaolzMYr41qS3KZLKjZKYSYuMXzojoWkUkRdgtXuckeFiiv2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ut6K2NK4mY+LzGOVLaQIi2kG01UWfl+N4mbvJjW+sNY=;
 b=ve6n8EQLH8lhG/6VJ4HPmQnGWCGrCfAcEvrER56AEshPCV9FUKkpaLNJQDSeEJ1N8flSYZmDsYfFwi5yD6z6WgIAkziFpbjdyV6dQMvrOifwd/+78eytfMkt5r0LgYU+/Q001vdi+bVquO9o9F7nx+2foL4PyD7ksuEFOQSwlbKOfwZ1z7O/ZkfelhlQlMOScViG04TXNvyFRhLYwWvG+s4mhe+Q4/drRjvNi4WjGZpV533Z0m1I6h09DS689o9JqCYo7bp+gNb2dGSf2qtZ5AxiPHNyCuyJDWKuMfIdCD4gkMmWAUCp6dI7xasTd8+SQyv4GxUAP3kI6kEVDqeI2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ut6K2NK4mY+LzGOVLaQIi2kG01UWfl+N4mbvJjW+sNY=;
 b=QxB3aJnjk3nMQyj/kMl0UO/dCaFpYKn4Rx+tmIfLQhlX4HgaaX7OIW/QxJg6U2W4pEnXxrlz9sSpY17jmdpySO0koT+nkDdflp3oQ82FmYPRIX3haM9RHUZxyPLC61wbA7AfoWleGi6nru2+pDybVPAFI4KarsxzmbmWhNVEgM4=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com (2603:10a6:190:53::6)
 by PAVPR08MB9859.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:07:25 +0000
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28]) by MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:07:25 +0000
From: Karunika Choo <karunika.choo@arm.com>
To: dri-devel@lists.freedesktop.org
Cc: nd@arm.com, Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 linux-kernel@vger.kernel.org, Akash Goel <akash.goel@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Subject: [PATCH v1 06/13] drm/panthor: Discover resources assigned to each
 resource group
Date: Fri, 11 Dec 2026 16:06:28 +0000
Message-ID: <20261211160642.652431-7-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160642.652431-1-karunika.choo@arm.com>
References: <20261211160642.652431-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LN2PEPF000202D8.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::58b) To MMZPR08MB669593.eurprd08.prod.outlook.com
 (2603:10a6:190:53::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MMZPR08MB669593:EE_|PAVPR08MB9859:EE_|DU2PEPF00028CFC:EE_|GV2PR08MB929523:EE_
client-request-id: 8e2fd23a-b530-4457-8f1e-fddba3e30128
request-id: 0285e06c-0b7c-40ca-a60f-08df57a0d8b5
X-MS-Office365-Filtering-Correlation-Id: b40ce55a-4ce7-4099-abeb-08df57a0ed78
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|10067099003|261021123027099003|261022075727099003|56012099006|261021121427099003|261022105027099003|11063799006|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info-Original: youswzqu5Y65Oo4ONe35jejclUlQYc0mGHh1smkNg+QnAtf9tU4CXo2tXGKCHuCnVhVCPIKhzEWmOeSQkxIa78DWxNr9MavBSo0KeY4mXC+Gn+4ZGDnktMjseB1FtKJbrzW2kOwPQZrTEiv5R2uVSYWaQl5S6eddjiCtX0B5hVmGGE89lVoIlSSBnq3iVrzemGHh7MA/rUEynG8hsCwXf+ZkqCuhMJ2A3aeerR/pO2AS9MSCHxzOlDmQEopLRY+dTiFbQSVuuCXSIQZhyZ7HgWnYGOkvf/JUJrjz9DBTFOaV+tyr9NhBF1fWJvnLJSUVKpt7PZ4xBOWnnHYAcpiqjQKyHhuLFKRZrZSurHZBQqPqV7NUr67snSedoBA2rqVvc9hWTG+4TR8IdBWfJVUieqCC8xfKGatC2EEII0zgk+Oo2HbCuhhL1et1hM2lDLepqT0cPjTAHWFEZN5bULxcnAAuQML+RO+oHqbyLJdPuhD7z4Tmw5SMcLQOZrnI1rtJAgeSDQNcjNZOLg0QAim7bvNySscpXL6W1iiuxBcS0+FVFe7TOqX1MownPOptsBF39U/Z/Xyr/AtbevDIhP25S7qu1c0jHdoVNmZUI3+ZCefCBCr8U0Ut3t3En4OW7P6uLoRAIbXk3khjJvxGpe+wGzOa63qdbuufPEvohrFEbkg=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(10067099003)(261021123027099003)(261022075727099003)(56012099006)(261021121427099003)(261022105027099003)(11063799006)(6133799003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: Kte73yGoGseiIIqjYb0trjgFFRza0i/Tm3BPmTGO0H7ooOZLRhqf+cigidQ+M59euQcvZZvMFE+1tSI8NSM92CislcxEtR6w++ByhT33dKbq1lZ0g00rR6YJ74J/hP6bA+mJ9om6QJd+f8uxBFNyu80fa4rEBHWHlDGzKDGGzg7GdcGx16/ZBC2Z1x5fUSuw9YjCjF87wDbyNtnpfF5MxcJme0WBaShnT3XTF6nlm6NmIdZs0ldm9pcTH3Hgs71uPMN6csgCc9QC932Mwe5Tm3wbmyL9etVG8PNBbQ9w9SQfsQyNWTfjRM3pemW6m8iar/XAEVGxKYlAsgs7jDalYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR08MB9859
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DU2PEPF00028CFC.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 0285e06c-0b7c-40ca-a60f-08df57a0d8b5
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|14060799003|82310400026|376014|35042699022|36860700016|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261022075727099003|261028144727099003|56012099006|10067099003|11063799006|6133799003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: lFUl1gCia/OrEiQA+OZeQb+hIDNPsdWl71k2ume5UX+VwQLnUL27hwcvdYVVCzfYL0LWDw2NpGxON0K1CK64pl4Abekq6ecFIzl7yQa75mS8Cbf1esH8Vk5A/Rb6rPGi759Io6x0BBfKaXXwtAuAtL/tlM33qQYQYUdnyqxVyihAAMn6E5wRwlpnAbPMKytT/wXoN0rHkEvPXehiGFVzab+ylr4SaNGWqooWpe4acHoiw10JT7V1tri51gl7EQasmqijUCKFhd+750/ALkisYQY2rw9vE22XJ+Oo1srwll1NZaVdYE6f1SkyIC4Zv94i34af6IpgHcMVYYg8P/BlEmeCY30r+bWENqHScQWAHHdplFEh0e1CrPDuh3xIqqKr3+kcGojWyAsqlp9Li0vpPBZ7A45WFbZDpWqRzctVSL5OM+w7RyqXXBcOCL8JEyzE5SC1xzGhxNEhr4AnKJ6ftmzohx5PJalGfldcVPQM+tnNbHUnkbjEzapSflYOB3CAKb4OfvmB7ibedYgZZfLyA7neSFA2h76chMvfVWWENMqJ/vzigT5fMRZ2KZtMo43uxoMisllRAfe0hhZYGEkx5UeJzpTknscf2+2XXGc+hFzlLVnLSnNzCGIJDTLxFt+MdOfzp5KztOLbUN1MSNiFcpwTAQe+diPSNGGkYxHB3IVwGY9ERpeEKIRUP80sw9sBOnJTp9GHGUNYZmPRiwVMeQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(14060799003)(82310400026)(376014)(35042699022)(36860700016)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261022075727099003)(261028144727099003)(56012099006)(10067099003)(11063799006)(6133799003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9UVc1UVEej+12ZZOyputXQsypRKaw6kr6PTkiLinmvP+UzhOGLwjgp5KLcVpfmFM1otkRozv6npgWCLsMgp3geE8BnQVpsqIDdatRvGPHIYE2V6H0irYhdzgEXb5IK8JWC8TXbGgJ0bx18MzN+GK7gnW91S27oDwG+MQixePtfIflyrZ5NksnVM+g6KcY8U/fgfRmLQaYva/rTjI4spJbakQeKOTFGIzCWg3sMjEeXSzOtZtd/i+Tqf9gRNn3C8HNTovbYuHhv3GadfWFNu20M1pXguhSgQ2v5CE4MmNxUVy87KdSg1IBVRUeV7NK5m93GWhvRDk3B4dQRyRHeD2kv3osTA/3ysx6TL9xjEV5gCm2nluWd7pvI3sNkXQVqyfGufEeh7KKmbZZTTW8eV6QHTJ7tHar/viyX8j30aGap0VXtt211332frsYHEKolgY
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:07:59.9313 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b40ce55a-4ce7-4099-abeb-08df57a0ed78
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028CFC.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR08MB929523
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Resource groups expose masks describing the slices, partition controls,
and access windows assigned to them.

Cache those masks at resource-group init time, derive the
partition-control to resource-group map from them, and validate default
access-window assignments against the owning resource group before
enabling schedulers.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
 .../panthor/arbitration/panthor_arbitration.h |  3 +
 .../arbitration/panthor_arbitration_drv.c     | 46 ++++++++++++-
 .../arbitration/panthor_resource_group.c      | 64 ++++++++++++++++++-
 .../arbitration/panthor_resource_group.h      |  7 ++
 4 files changed, 117 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
index 0fcaf393a7d3..c0d1e3b01d16 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
@@ -47,6 +47,9 @@ struct panthor_arbitration {
 	/** @assignment_lock: Protects assignments */
 	spinlock_t assignment_lock;
 
+	/** @pc_rg_map: Stores assignment of PC to RG. */
+	s8 pc_rg_map[AM_ARB_MAX_PC_COUNT];
+
 	/** @aw_sched_map: Tracks assignment of AW to sched instance */
 	s8 aw_sched_map[AM_ARB_MAX_AW_COUNT];
 
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
index 4bbab9c57024..67610b41bd60 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
@@ -222,7 +222,33 @@ static void arbitration_retry_pending_requests(struct panthor_arbitration *adev,
 
 static int arbitration_resource_init(struct panthor_arbitration *adev)
 {
+	struct device *dev = adev->dev;
 	struct panthor_arbitration_dt_info *dt_info = &adev->dt_info;
+	u8 seen_pc_mask = 0;
+
+	/* Unpack PC to RG assignments.*/
+	for (int i = 0; i < AM_ARB_MAX_RG_COUNT; i++) {
+		struct panthor_resource_group *rg = adev->rg[i];
+		unsigned long pc_mask;
+		u8 pc_id;
+
+		if (!rg)
+			continue;
+
+		pc_mask = panthor_resource_group_get_am_partition_mask(rg);
+		if (pc_mask & seen_pc_mask)
+			return dev_err_probe(
+				adev->dev, -EINVAL,
+				"pc mask 0x%lx overlaps with existing mask 0x%x",
+				pc_mask, seen_pc_mask);
+
+		seen_pc_mask |= pc_mask;
+
+		scoped_guard(spinlock_irqsave, &adev->assignment_lock) {
+			for_each_set_bit(pc_id, &pc_mask, AM_ARB_MAX_PC_COUNT)
+				adev->pc_rg_map[pc_id] = i;
+		}
+	}
 
 	/*
 	 * If arm,access-window-mask is not defined or set to 0, assign AWs to
@@ -233,12 +259,27 @@ static int arbitration_resource_init(struct panthor_arbitration *adev)
 
 	for (int i = 0; i < AM_ARB_MAX_PC_COUNT; i++) {
 		unsigned long pc_aw_mask = dt_info->default_aw_masks[i];
+		struct panthor_resource_group *rg;
+		int rg_idx = adev->pc_rg_map[i];
+		u32 rg_aw_mask;
 		u8 aw_id;
 		int ret;
 
-		if (!adev->pc[i] || !adev->sched[i])
+		if (rg_idx < 0)
 			continue;
 
+		rg = adev->rg[rg_idx];
+
+		if (!adev->pc[i] || !adev->sched[i] || !rg)
+			continue;
+
+		rg_aw_mask = panthor_resource_group_get_am_aw_mask(rg);
+		if (pc_aw_mask & ~rg_aw_mask)
+			return dev_err_probe(
+				dev, -EINVAL,
+				"%s[%d] (0x%lx) must be a subset of AWs assigned to the resource group 0x%x",
+				DT_ASSIGNED_AW, i, pc_aw_mask, rg_aw_mask);
+
 		scoped_guard(spinlock_irqsave, &adev->assignment_lock) {
 			for_each_set_bit(aw_id, &pc_aw_mask, AM_ARB_MAX_AW_COUNT)
 				adev->aw_sched_map[aw_id] = i;
@@ -358,6 +399,9 @@ static int panthor_arbitration_probe(struct platform_device *pdev)
 	for (int i = 0; i < AM_ARB_MAX_AW_COUNT; i++)
 		adev->aw_sched_map[i] = -1;
 
+	for (int i = 0; i < AM_ARB_MAX_PC_COUNT; i++)
+		adev->pc_rg_map[i] = -1;
+
 	dev_set_drvdata(dev, adev);
 
 	ret = arbitration_dt_parse_properties(adev);
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
index a9d556fce007..cb16663f9e19 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
@@ -14,6 +14,10 @@
 #include "panthor_device_io.h"
 #include "panthor_resource_group.h"
 
+#define AM_SLICE_MASK				0x40
+#define AM_PARTITION_MASK			0x44
+#define AM_AW_MASK				0x48
+
 #define AM_RG_IRQ_RAWSTAT			0x80
 #define AM_RG_IRQ_CLEAR				0x84
 #define AM_RG_IRQ_MASK				0x88
@@ -24,6 +28,12 @@
 
 #define AM_RG_RETRY_DELAY_US			10
 
+struct rg_resource_info {
+	u32 am_slice_mask;
+	u32 am_partition_mask;
+	u32 am_aw_mask;
+};
+
 struct rg_aw_data {
 	/** @msg: Messaging data */
 	struct panthor_am_msg msg;
@@ -42,6 +52,9 @@ struct panthor_resource_group {
 	/** @am_info: AM_DISCOVER info */
 	struct panthor_am_info am_info;
 
+	/** @resource_info: Boot-time resource assignment info */
+	struct rg_resource_info resource_info;
+
 	/** @irq: IRQ number */
 	int irq;
 
@@ -141,7 +154,10 @@ static void rg_respond_to_handshake(struct panthor_resource_group *rg,
 
 static void rg_handshake_init(struct panthor_resource_group *rg)
 {
-	for (u8 aw_id = 0; aw_id < AM_ARB_MAX_AW_COUNT; aw_id++)
+	unsigned long mask = panthor_resource_group_get_am_aw_mask(rg);
+	u8 aw_id;
+
+	for_each_set_bit(aw_id, &mask, AM_ARB_MAX_AW_COUNT)
 		rg_send_init_msg(rg, aw_id, 0, AM_MSG_CURRENT_VERSION);
 }
 
@@ -286,6 +302,23 @@ void panthor_resource_group_term(struct panthor_arbitration *adev)
 	}
 }
 
+static void resource_group_resource_info_init(struct panthor_resource_group *rg)
+{
+	struct rg_resource_info *res = &rg->resource_info;
+
+	if (panthor_am_has_partitioning(&rg->am_info)) {
+		res->am_slice_mask = gpu_read(rg->iomem, AM_SLICE_MASK);
+		res->am_partition_mask = gpu_read(rg->iomem, AM_PARTITION_MASK);
+		res->am_aw_mask = gpu_read(rg->iomem, AM_AW_MASK);
+	} else {
+		u8 aw_count = panthor_am_aw_count(&rg->am_info);
+
+		res->am_slice_mask = BIT(0);
+		res->am_partition_mask = BIT(0);
+		res->am_aw_mask = GENMASK(aw_count - 1, 0);
+	}
+}
+
 static int resource_group_init(struct panthor_arbitration *adev, int i)
 {
 	struct panthor_resource_group *rg;
@@ -334,8 +367,20 @@ static int resource_group_init(struct panthor_arbitration *adev, int i)
 	if (i >= panthor_am_resource_group_count(&rg->am_info))
 		return -ENODEV;
 
-	rg->wq = devm_alloc_ordered_workqueue(dev, "panthor-%s-wq", WQ_FREEZABLE, name);
+	/*
+	 * These values are set at boot via the panthor-system DT properties and
+	 * are not expected to change during runtime. If no partition or access
+	 * window is assigned to this resource group, it will not be usable.
+	 * Skip initialization of this instance.
+	 */
+	resource_group_resource_info_init(rg);
+	if (!rg->resource_info.am_slice_mask ||
+	    !rg->resource_info.am_partition_mask ||
+	    !rg->resource_info.am_aw_mask) {
+		return -ENODEV;
+	}
 
+	rg->wq = devm_alloc_ordered_workqueue(dev, "panthor-%s-wq", WQ_FREEZABLE, name);
 	if (!rg->wq)
 		return -ENOMEM;
 
@@ -384,3 +429,18 @@ int panthor_resource_group_init(struct panthor_arbitration *adev)
 
 	return 0;
 }
+
+u32 panthor_resource_group_get_am_slice_mask(struct panthor_resource_group *rg)
+{
+	return rg->resource_info.am_slice_mask;
+}
+
+u32 panthor_resource_group_get_am_partition_mask(struct panthor_resource_group *rg)
+{
+	return rg->resource_info.am_partition_mask;
+}
+
+u32 panthor_resource_group_get_am_aw_mask(struct panthor_resource_group *rg)
+{
+	return rg->resource_info.am_aw_mask;
+}
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h
index b8633abdd8eb..7aacf8d39eaf 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h
@@ -8,6 +8,7 @@
 
 struct device;
 struct panthor_arbitration;
+struct panthor_resource_group;
 
 int panthor_resource_group_init(struct panthor_arbitration *adev);
 
@@ -17,4 +18,10 @@ int panthor_resource_group_suspend(struct panthor_arbitration *adev);
 
 int panthor_resource_group_resume(struct panthor_arbitration *adev);
 
+u32 panthor_resource_group_get_am_slice_mask(struct panthor_resource_group *rg);
+
+u32 panthor_resource_group_get_am_partition_mask(struct panthor_resource_group *rg);
+
+u32 panthor_resource_group_get_am_aw_mask(struct panthor_resource_group *rg);
+
 #endif
-- 
2.43.0

