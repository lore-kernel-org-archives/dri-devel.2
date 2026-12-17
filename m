Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED01A606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 06:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=MwSeIOGw;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Lh9cVW4L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BDB210E47F;
	Thu, 17 Dec 2026 06:18:00 +0000 (UTC)
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B383C10E3BC
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 06:17:48 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH3b2N51889329; Thu, 17 Dec 2026 00:17:32 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=LfMhaFUHLzxPzZOqZhmPOO+egYHQUoy85iM1VVSi9
 m8=; b=MwSeIOGwoSwifNXQ2qthSiv7qb8dJqoSwIfmAmNTqqSPlKCzVNJajeWzO
 6thI07okwVs3nlu3bVcM/Vz4FQPmZ4/hZ146rgJNrImUjKH9ln3/WpXqrFVI9FyK
 kJo3kaJn8jGBOobKc8+gE3sDR7uKkgy5MqODzc+Kp9ng+X1VcMI3EzPkDf5dUdEg
 gbUsgPotwsMEbIt+TA6AXx8CVf+wxJqci+C6cOt7OANKvLlMbU1DrpC9gC3OW76B
 PI5ihn4yJC1Ejd6jIFgl2wS21N+Z/e4RhQK9tbGwoGtxlUkByR2WLN2TrGgYOJqo
 nylpj/RBPnGFx9EDEVD5xSluR+PDg==
Received: from mw6pr02cu001.outbound.protection.outlook.com
 (mail-westus2azon11012016.outbound.protection.outlook.com [52.101.48.16])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jm6hth2g5-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 17 Dec 2026 00:17:31 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=io4W7nNzsLyTwBJ6YsrWve99sYnTtx+HeZ6KXeDmf64Ryf/eNyR1EKBu0c6BJNvjHO+GUzkZwGvIcdFAomm3T7p7KEPYItTvstfja4cUL+PAMFVrQI2eifLiRHVciHFIZq6DSEngLArfL1do22KTMqobtSMzrjXns5rC7Z4IsyExcHypJNsNLgKQl771DE81XUwwk8hPN3d1uh/qRNQIRdw+e4/JhLgewNvRkZIIeJyUrfxikJVru6gLKa8I/6OEH8lek99U6hxUhCJDELW6FgxFRJ38/OgdNogtriewhJaO/vo8nhMfyrywyztDO8ulaFvyUPRrsvJWYRWGs0TPaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LfMhaFUHLzxPzZOqZhmPOO+egYHQUoy85iM1VVSi9m8=;
 b=vxwxkY4ixIcApVfBnLstfFKPbWXpoEJt8BHbgHvlJld+n9vnapwl5I4PIOL4SkPHRgfkiGz+04DC0aRsCGfzoSMsuvOASRZDyxIuWYVxX7NDGGMMfohN3i29S1VXw4kvkfXstzf6omejmEgWwmD7+bvXzDiI4ZTtWLK2SKEdHMVOcqqIflsexHH4Dc3S2f2pL9xJ2k181/6OTbq3cLoOsQJun72IBnKYn6gxOQY/6lKc+ZjxxI4VN2yGV1uedwqj7fdH7ZLDdo+rniC6tAdqxOHsg8d9yNZ8wnaqxY+7+7edG4F+iRCQj0njcxIJcHDH9QR36iD626o2suJOtYctSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=phytec.de smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LfMhaFUHLzxPzZOqZhmPOO+egYHQUoy85iM1VVSi9m8=;
 b=Lh9cVW4Lrx7M7aG4brslzlYi1IAtgNIdH0fwk8rNCtBMrPo2A7KHt8cxLfiqjvbQOkUOy/PMWa9MPDZIuwHuuYW6gbe0iDEQFv8Fv9UqGW1H9KiCgoCjdOQwTGzL4+igFEf5ffiSMehrhNJc6OVq0OWdrpOFqfsvtisTp4WyxEU=
Received: from BN9PR03CA0959.namprd03.prod.outlook.com (2603:10b6:408:108::34)
 by DS7PR10MB4975.namprd10.prod.outlook.com (2603:10b6:5:3b1::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 06:17:27 +0000
Received: from BL6PEPF0006C3E1.namprd02.prod.outlook.com
 (2603:10b6:408:108:cafe::ac) by BN9PR03CA0959.outlook.office365.com
 (2603:10b6:408:108::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 17 Dec 2026 06:17:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BL6PEPF0006C3E1.mail.protection.outlook.com (10.167.249.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 06:17:27 +0000
Received: from DLEE202.ent.ti.com (157.170.170.77) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 00:17:08 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 00:17:08 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 00:17:08 -0600
Received: from [10.249.34.25] ([10.249.34.25])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BH6H7L6907440;
 Thu, 17 Dec 2026 00:17:07 -0600
Message-ID: <281d6129-24db-4179-969c-771047ecea40@ti.com>
Date: Thu, 17 Dec 2026 00:17:06 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 06/10] drm/bridge: sii902x: Convert to
 DRM_BRIDGE_OP_HDMI
To: Maxime Ripard <mripard@kernel.org>
CC: <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, "Wadim
 Egorov" <w.egorov@phytec.de>, Devarsh Thakkar <devarsht@ti.com>
References: <20261216071555.3538537-1-sen@ti.com>
 <20261216071555.3538537-7-sen@ti.com> <ayJM3gI5zYTayyiA@houat>
Content-Language: en-US
From: "Wang, Sen" <sen@ti.com>
In-Reply-To: <ayJM3gI5zYTayyiA@houat>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3E1:EE_|DS7PR10MB4975:EE_
X-MS-Office365-Filtering-Correlation-Id: 80d6c56d-d731-4198-ed20-08df5c056c55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|7416014|376014|1800799024|56012099006|4143699003|6133799003|22082099003|18002099003|261026140227099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: +WwVFXVUu6SmvAIYcn9jU2VBa2e/tWI1+iTU3JkKFB2V/BLQzmj/iuEaRar7rP+yrh6XfsnX+o35gCHxJ7oR2eDbN9JAFw2tndU2sgJPCe965qIHNdoikuizRGx5/jG84PjsPvn0eoJ8B8z3mnm8s8bOk7GtIjSAcDeAZW01jttxFhCK8gOCX10eDNxG/xQSzyh0pbcZdj3ex9H6EiRKuoiYhWI+EZ8rIMda0eupHknMAQF0HnIMvzFhQ/tPM0XcjDlJktCF3iwOqNWegPClyCzzdKzPRMSB7odOXaKBVFUtfznnCC7pvB0yjGnlsN45UpUwfqnMQKkrQz8dygKx6gDYpRcCk38jM3OKMHn/OrQoh4t4E25gf1pTG+fh1hA02wY5M7vhtBjBdjQObiBogsJ6Rj60+KpkbKscC/qhVgjM+QncwuoSrfLsSKyADdlKppaQznWDZkkQLtQDFMQnO0vdkTYHBLHFAPdmOEOIh14pWOnvjA4vwWlKfd+MT0SbEF0C+48KgctM+bML9WfHNeWY8fYIePC4qWCy3FXk/p6CxFxI4BHRAfVRNdPdksiKLGBNfrLXycUS0tqwWGKAUGryL9dY3O1BIAzGyfUQsSEYhV2T4MQN4a5aODFhlQQF/86qdGdivr0BHohlgDsTpgqyyR2k3jBbzin0tvfr1uZlJp45fAfXy9buODgK1+S30d0iA/HyuDodJlJhU+o1Zg==
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(7416014)(376014)(1800799024)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: V9EtyCrR2JTqjlIifjJjVwWezMipUKw7qm159IfZxfJitHYGj4R2HVjapeU+VTYMU6l3S+Es9Ge6sMQB8DXPojQOwt65RMfNqbX9ysVsEU6lxIeTao3L6HJwEh+KKwnQT10ttDR4EIcSY/BpJ5TotpOMPk1ct0YiHd6+ePkri4miJWifVDrzdoQsbo8RK+XT6XCdFWNvyJzN2IcN80NR2FXe0ZVRTKdW0IcVyfCLgrsp0NyyVwdyemWAjJPr/IZCsdy89f+YdtsWZeowblPzGeDF7eV7FVfVNqaYXJ8E0UiEc1mc7W8QB7x9/Rmneyzs6vnVkCrK5yv8SuZoX7mpHr2xaM0bm39Os7FC2A4F8A7RZfqcQalCx7vXAQ7Itqo886a64QoootZbaU507fovoeL5QvIIBXfxtkJ9t21dVgTYKBr1W3kuDdp7bMtJuGfG
X-Exchange-RoutingPolicyChecked: ek13eC2on4rVnvvmXAhSoukRa6XThK63z/lfHJ+ooL7akZEC3h35EmOpiCUy6cFNh0lxI5XnrKB9j7y91pMEw1mFRhcvAPRwUJxXcwgRDQDNMLuUO0yKD0IWwl2KJdbJd5Y0el7KPNFLw6kn+9QZQuAsbrzbEnQEoq7Luy8h3jfGmAMvFFCX11/XgCtYlp+0dg0LLXkqYBxdVTZ5EWpK6Qla3W4L2ici4ANtPWUAeD08qrgy8ZxyX4iFif8qHqzYMVmm7FNiUefa1SYp01/ry+PLGQH/wTn3ElfJ2pfqKUJeLp8TRcXXQ+mhho9YcVsuC14o/A6/gyknHiMC5C+rXQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:17:27.0839 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 80d6c56d-d731-4198-ed20-08df5c056c55
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3E1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB4975
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNCBTYWx0ZWRfXyoOwzXTS1bhd
 lNwWrmjpG1u7JPZYjvLyZowfSlYXhCfN3tqJ++TEo4hajq7+SXxL5BDzEEpqIcShVhBNUvlhwK6
 KylKSHD7Be1ZXKyQ2sFihIkP6UWVcIs=
X-Proofpoint-ORIG-GUID: rHsVEpuOxAIsID_5ZUw9rb1bdRWW7JSG
X-Proofpoint-GUID: rHsVEpuOxAIsID_5ZUw9rb1bdRWW7JSG
X-Authority-Analysis: v=2.4 cv=H9pOUOYi c=1 sm=1 tr=0 ts=6b237e7b cx=c_pps
 a=V6LhDW2JNEJwPIi/f6b7qA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8
 a=szuY2mSJE24P_b_lyD0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNCBTYWx0ZWRfX8ixa8CuQC8ds
 Sco+zLDE1/tDovJUaVrfJqkUPD7gSYJNITpmoIqMwWsiT8P0AdNbD/YWtbXrKAtOl6dqrxN592v
 DqGxS5euSAVUtYB7XBYzEQ7KLqkF7A9RxpyqsRmpSenHEvdjThtc5vHw0HEmIoMTXIdeurjKBOt
 UJvDUUhz9LAH6obXQ17gj1MgdXJBPpQYcoCnHbqriQT2uG3Quk7zPPNaqL8nCovoX/RJln+hMKm
 HLHWeXpt7UjY0GkPVDwlOCz44ztbCcqoPL43NiqlqhneSpVWpslNT7uu/T3oNXrrfkfFn2gIzev
 SHuRcySqwrXqjB4KThDEzk4Cn5LjqSY2efqzk/9daAgdBSKHGF/PbzxcwRFHIwjI3mG1Mfn+Mok
 848ywxY8SrtjvxQG85L6a2pdP/1pMiNSk+yYyHVFw8KVe5yeOa4cdMQ+l8Q34Bfcs47OpzOiWpH
 WdDyXO7E4vpMo/2MlEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0
 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170024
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime, thanks for the review,

On 12/16/2026 2:38 AM, Maxime Ripard wrote:
> On Wed, Dec 16, 2026 at 01:15:50AM -0600, Sen Wang wrote:
>> When the display driver attaches the bridge with
>> DRM_BRIDGE_ATTACH_NO_CONNECTOR, the bridge still builds the AVI
>> InfoFrame reports the ELD from its own struct, which is currently empty.
>> The AVI InfoFrame ignores the sink's EDID, and ALSA gets an empty ELD.
>>
>> Therefore use DRM_BRIDGE_OP_HDMI, and DRM_BRIDGE_OP_HDMI_AUDIO when audio
>> is described in dt, so that the bridge connector builds the InfoFrams from
>> its own state and registers the audio codec with the sink's ELD.
>>
>> This patch adds the required callbacks for DRM_BRIDGE_OP_HDMI/AUDIO,
>> namely:
>>
>> - hdmi_tmds_char_rate_valid
>> - AVI, HDMI and Audio InfoFrame write and clear
>> - hdmi_audio startup, prepare, shutdown and mute_stream
>>
>> As well as the bridge vendor/product strings, and the Kconfig selects for
>> the helper.
>>
>> Signed-off-by: Sen Wang <sen@ti.com>
>> ---
>> @@ -396,6 +397,10 @@ static void sii902x_set_video_mode(struct sii902x *sii902x,
>>  	if (ret)
>>  		goto out;
>>  
>> +	/* The HDMI connector helpers write the infoframes for the bridge connector */
>> +	if (!sii902x->connector.dev)
>> +		goto out;
>> +
> 
> Why would this condition be false?
> 
I kept the old code path of when a display driver attaches w/o
DRM_BRIDGE_ATTACH_NO_CONNECTOR, so right now it would still create the
old plain drm_connector.

Looking at other drivers (adv7511) maybe the preference now is to have
drm_bridge_connector instead for this case and drop the old code path
completely, but I'm not certain because I don't have a board with this
configuration to test with.

Would you suggest me to call drm_bridge_connector_init() in this case?


>>  	ret = drm_hdmi_avi_infoframe_from_display_mode(&frame,
>>  						       &sii902x->connector, adj);
>>  	if (ret < 0) {
>> @@ -444,6 +449,9 @@ static void sii902x_bridge_atomic_enable(struct drm_bridge *bridge,
>>  
>>  	sii902x_set_video_mode(sii902x, &crtc_state->adjusted_mode);
>>  
>> +	if (connector->hdmi.funcs)
>> +		drm_atomic_helper_connector_hdmi_update_infoframes(connector, state);
>> +
> 
> Ditto
> 

Same here, preserved for the old drm_connector path but I can go with
drm_bridge_connector.

>> +static enum drm_mode_status
>> +sii902x_bridge_hdmi_tmds_char_rate_valid(const struct drm_bridge *bridge,
>> +					 const struct drm_display_mode *mode,
>> +					 unsigned long long tmds_rate)
>> +{
>> +	if (tmds_rate < SII902X_MIN_PIXEL_CLOCK_KHZ * 1000ULL)
>> +		return MODE_CLOCK_LOW;
>> +
>> +	if (tmds_rate > SII902X_MAX_PIXEL_CLOCK_KHZ * 1000ULL)
>> +		return MODE_CLOCK_HIGH;
>> +
>> +	return MODE_OK;
>> +}
> 
> These will be filtered out already. You can drop it.
> 

Sounds good

>> +/* The audio infoframe uses the only misc infoframe buffer, so no HDMI VSIF */
>> +static int sii902x_bridge_hdmi_write_hdmi_infoframe(struct drm_bridge *bridge,
>> +						    const u8 *buffer,
>> +						    size_t len)
>> +{
>> +	return 0;
>> +}
> 
> I don't think that's true? My understanding is that you can write up to
> 7 infoframes in the misc infoframe register, including audio and VSIF
> 
> Maxime

You're probably right, I don't have the TPI register map for this
device. I assumed it this way and display/audio works just fine without
VSIF and SPD infoframe.

If there's any external reference that you're aware of I would love to
take a look, but anyhow I can strip the comment and leave it unimplemented.

Happy holidays,
Sen Wang
