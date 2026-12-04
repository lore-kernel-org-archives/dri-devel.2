Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9516606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=proofpoint header.b=TE1ARFox;
	dkim=temperror header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=selector2 header.b=XPjD9abr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A81B210FB9B;
	Tue,  8 Dec 2026 15:43:16 +0000 (UTC)
X-Greylist: delayed 1437 seconds by postgrey-1.36 at gabe;
 Fri, 04 Dec 2026 12:15:15 UTC
Received: from mx0a-0014ca01.pphosted.com (mx0b-0014ca01.pphosted.com
 [208.86.201.193])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A27DB10E686
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 12:15:15 +0000 (UTC)
Received: from pps.filterd (m0042333.ppops.net [127.0.0.1])
 by mx0b-0014ca01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BHCHH2550320; Fri, 4 Dec 2026 03:50:45 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=proofpoint;
 bh=485nm+iu/qCJlZEN9j71p1/Od9UPj/89WUHsWFbUQss=; b=TE1ARFoxLqLD
 GRKxuOziJQgkOUUJnWfADqK8ueyAKVhOC0PsPfykgisJ5WYerLxYqW3aHMzBQagQ
 5IdnKAVMvsmFZT0aKuWCdSATnbWrzlYAgg/5u5OS/rf0JhiSFHKd/1+Vj352pumm
 +XPdHufEXj5Whfl0LNp2ZTB2VJHcdYfUPONG/VYuhjrJj6Y8SpZnbWJPk2kQ34Lv
 /cVcNqAtVQpajYzhYXdZf0gxokqvxG8GIExDj8GF/kOQbftktQ5rJFjw47TEDjQc
 hwLkaAFaiSzqWrPJrIUpnwO8St5QAtF/BlbaeUgn1YhS7WcrOU3xyuxTPr1r5TH6
 AmMYnAYu6w==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11013005.outbound.protection.outlook.com
 [40.107.201.5])
 by mx0b-0014ca01.pphosted.com (PPS) with ESMTPS id 4jbq7vjcth-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 04 Dec 2026 03:50:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DygHXe8ZfUh4IpylsaM7f0c+YUQm0HgYxcrk22SN8/bCFuG/dWaU9XpWHJDf2LrGR0Fq5Yxmm9EmhAQGckyHOT4q3+O3ijy7aGd39oj91GRVG8lrX7DQeMF8dgZLrRvlnZ1hc508vLQ7/K2/g2dmxfvGg6p1oCyOydAJseNRi5GpP5NoLjvKg340pam486HPaM/k8bIJE7t+CtO0QfZlsHIS2x5+5RAqqKpaB94sJmyZjGXdEW3a3LB4sKjtpK4wvSczMi/cQztKfANllpz6LG+8q36UNf9oCIvYurvBpdZpIlQMv59d+DhTEQ7H6VkJ8eDP65c/CjACi6ASsXxLxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=485nm+iu/qCJlZEN9j71p1/Od9UPj/89WUHsWFbUQss=;
 b=cMlZ8cwmT2C/xQEQVjErKKeebPxZdxjVBg0By1NwVR5mGIfyON/9FDUHS2kh8ubrvl0PEI/7js9pMPFd5UUCENIEQWHlEtdWfx3ZReHkcpAcElim534xSJnVUwMCX/rzsBVjA9X7uMUYcA7mTCDUtQyyvkc42jtrydsBj8vuXx0hvfCYI/ars+IdgDTz4johFL+oL7LUjb5J3WozMsuinJAkUtfwLvJ/tUG6JLlYdf5rgEQJYS2+M8y6aZHGMQYvI6ZH+9Lef3OlUyR43KNXEuo7ID+xBPiUr84wtXmufvRhLhb0upoaWpj4cVuMpZW7EDOqElTANvGiGI/8n1O5UA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cadence.com; dmarc=pass action=none header.from=cadence.com;
 dkim=pass header.d=cadence.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=485nm+iu/qCJlZEN9j71p1/Od9UPj/89WUHsWFbUQss=;
 b=XPjD9abrE9JKDOF/ALjZ6Ibk+hjcRxEqWuh1nkakt6yl52GVMEFJ64Ok64PKhXxUbszR9PX4SejuBY2d3xFmIwlOs6xxlDHWI1q8ekJW+iGwqoHly+kfAUXRCQ5N9kCJHJWkcZmSiARfBcfy6iDRHvfee6jEC3FmpvCXhZw4Hq7CUZ0eZ9HOQ7HcHIoM0CqblyXJiocKQ8tPJiRsWfctIsfmmN6666NNYJgIBUVo8VY7D1q1ZXCafRej4OcJfWHBruQy++1JHyh8LwPFocNoV30+gyAh6FVn8mMYuctxNVupyJkSbhkAWOXM8W66cIN+AXxyh5jWNV3pOCXTkvIGXQ==
Received: from DS0PR07MB11686.namprd07.prod.outlook.com (2603:10b6:8:28e::5)
 by IA4PR07MB11457.namprd07.prod.outlook.com (2603:10b6:208:557::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 11:50:42 +0000
Received: from DS0PR07MB11686.namprd07.prod.outlook.com
 ([fe80::1b48:3f69:7c6a:413e]) by DS0PR07MB11686.namprd07.prod.outlook.com
 ([fe80::1b48:3f69:7c6a:413e%4]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 11:50:41 +0000
From: Swapnil Kashinath Jakhade <sjakhade@cadence.com>
To: Benjamin Robin <benjamin.robin@bootlin.com>, Nishanth Menon <nm@ti.com>,
 Vignesh Raghavendra <vigneshr@ti.com>, Tero Kristo <kristo@kernel.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>,
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>, Neil
 Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, Jonas Karlman
 <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli
 <luca.ceresoli@bootlin.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>
CC: "thomas.petazzoni@bootlin.com" <thomas.petazzoni@bootlin.com>, Chintan
 Vankar <c-vankar@ti.com>, Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?utf-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>, Tawfik Bayouk
 <tawfik.bayouk@mobileye.com>, Vladimir Kondratiev
 <vladimir.kondratiev@mobileye.com>, "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org"
 <devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "linux-phy@lists.infradead.org"
 <linux-phy@lists.infradead.org>,
 Dmitry Guzman <Dmitry.Guzman@mobileye.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>, Milind Parab
 <mparab@cadence.com>
Subject: RE: [PATCH v2 06/22] phy: torrent: fix `RX_DIAG_NQST_CTRL` register
 address
Thread-Topic: [PATCH v2 06/22] phy: torrent: fix `RX_DIAG_NQST_CTRL` register
 address
Thread-Index: AQHdgm80+XpkJHeSU0yn30ORFHlwhbdMua9g
Date: Fri, 4 Dec 2026 11:50:41 +0000
Message-ID: <DS0PR07MB11686704DF7F405A563D54C1FC54A2@DS0PR07MB11686.namprd07.prod.outlook.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-6-0b493387347b@bootlin.com>
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-6-0b493387347b@bootlin.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-dg-rorf: true
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cadence.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS0PR07MB11686:EE_|IA4PR07MB11457:EE_
x-ms-office365-filtering-correlation-id: bc0998cb-0d62-445d-1283-08df51fcd2b9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|18002099003|22082099003|921020|261026140227099003|38070700021|10067099003|56012099006|261028144727099003|261022075727099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261021123027099003|261009223027099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info: U9xomr9akAx08gerUqhmKAJcKn3DFTbevUw/RPvaajEM4kQBsJGHh8/i+ckGTVgQ11CQs6wNBK7+DehuhdwsFteHfxKm2bbVh6AL5+B7X18k8idA8nYlZYPVfcrm+Iq4mtjvNzrF+9JvSlOPdk0UhOmlt4f0QZwv1YXE+U4a+26jWYoqb8VTOdzipTiI5efQ+kY938FFSc1NAahtCX1Rknj4Z/TrQAWCbURRW3LJZ3bjP5JZqdLiyC9wr2V3G48fsMHW94ZzIuLB7w6mKFJgYUkvVeQ6sJvm5ajjViVZYFOBnipGgpzPLZDHxrporNgF2mCvGs5uddtYqLHq1CCNu83+XpJlH5L/Gs4JnOdI6GsklyEtvcZmnngxn4sAfOKuwAk0z3KqddxzHB12ggTrKGbQxzab990ra48Fqus83wxXSR99OOQAe+r0Ytyn+vYg9fqOro00P9TJ+uPoiFUpf3iqFZTM6oTsRmUQnNILocikBqaO2hqWl/qqNKtzoK+wYjCP67LeKARp3D6Rh/lBT8CNhWpMIp8lw2oKAohqXkB7lvP3AcG9kxLcfw96FPUBxNV+nIrHuOSyqzejGysrINcpUjDwU0kkgdxJoRz5rFGjY7XxZDZEQIU6kF6X/tvAphsB+A2/G2+utyqYBOwHzNDTcp5/Yu4E9UslyX9TXzL60BIbC0/asrepsEhakUw3mKklFs7SaCIO+DAhegP7B9amzVryB2n3k5oYvfmkfNOrBZbkdRJylMQ/1RbF6Wzo
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR07MB11686.namprd07.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(18002099003)(22082099003)(921020)(261026140227099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZHNzZWUwaUtaV210Q2JrRXR4UDRzdHlaN2JzRWNzZTBGVWpVaHFNQzRaZHJx?=
 =?utf-8?B?TDhjalNtMllXZTFiQzQ4VzdodnVkdTFHb0ZNM2hFd3RNTHFBZ0VYNWpKc21x?=
 =?utf-8?B?VmpWRUZJcndIWi9lMnFlZ3gzY0FBZ05xMHA4TllSOEVuUjlVaTRoMTdJai9F?=
 =?utf-8?B?emtkZlEyKzczVkpRYjFveklxaklubmV1RHpXZm8vMzFBSTlvclR1N3dBL1Vn?=
 =?utf-8?B?R3R0ZEJ4R2loTWdlanduTzlIZnc4TXRxT2JKV051c0k3RHo1QVdyRHMrVW9Y?=
 =?utf-8?B?VGJCaFZuZ3hlanlvTzVlRjY1RVF2cCtqSXVMYkMra29JNTBiekJIRjJzMWlW?=
 =?utf-8?B?RkgzSXd3WW8xWjg2cnJHbXAvMFNIUDhkcEM3YzhrRzYwU1ppa1Z1L1ZpWWNS?=
 =?utf-8?B?U3NyNGM2SnprTURLV0U3bzQ4YzZRZ0dmUDI0bWtWYTFhRVBpd0FBUktmYVM3?=
 =?utf-8?B?OW9FM2lpOXVMT244emwwR3p6STd3R1RhRE9ha3RMd2RiU1pKUXJ3YXBHektD?=
 =?utf-8?B?dC82OFJ5Z3FHcjJqMllzeUFEbHpMZUQ4clY2cEJvZG53RFpWdUlRcmtGYndk?=
 =?utf-8?B?QnRwV21OZXJmcUVWallBbmcwQ0h2ZnFmcnhRcGxxY3RNYUhnMk1SOGV6TFJx?=
 =?utf-8?B?OHBxRHd2eXlHVVJ5T0hQTXA0T1hYb25sSXlBeVgyaGFITHZYWXd4dXcvSk56?=
 =?utf-8?B?OTRJR3BPeGdZeWVidTIzWk5zT2huM0VhbUVGZHNSQTlsWEl3TlpOL1VESmlk?=
 =?utf-8?B?Q3l4aWRMNHA4UGNNTHliTlkzSk4xdDdFQWI1RHVXUmNQcnBSMEYySjVCQUlV?=
 =?utf-8?B?V1FwaWF5R0F3QjdKME54NmRqL3FFVnVMSHF3MlNYU2N4NENHdnFQVFh4SkQz?=
 =?utf-8?B?ZnVWWDdOblNmSHpYSVlJb0gyREhBSlQ4M2g2OWF1a1VOSUN6Uko4cnpsRXE0?=
 =?utf-8?B?UkNtWW5DbUFJZ3EzUGFnTjlVVzlZazk2M1dMRk5KejN4M05mTzRQSThzbE1I?=
 =?utf-8?B?bEJjOHpCVEh3aDBrMTJQMm1YYVJuN0xWb3lWOXkwRTNVMU81Vk1QTS9uMDhi?=
 =?utf-8?B?NWJ0UC9QK1VVNkNDK0FPaCtKdmdjY29RLzFQUWRCRTBHc2VJa05pdENKT0h2?=
 =?utf-8?B?N0RRWmU3bWhWYWxjSnJEbnppVGtNQmFTRENzaUlTaUtxcVMzQUZ1SWFNcTBn?=
 =?utf-8?B?aW1jT0pRd0lCWUtBK0drUjdIRlIwbGZoOEp2cGJEMzgxT2JCbERhcUpRK2pt?=
 =?utf-8?B?T09sZXBIVy9IcUxJNFFTMTBNdFBCY0thSzhFaXpjVmpoZzhUZWlHY3VYcktC?=
 =?utf-8?B?M3hEMGZ2TzVBOE5zYnRCYUl5RkxtSVJnYWJmSndIOXluUDdZUk8vUHA1dklY?=
 =?utf-8?B?UE9XZmZXQ1dGckdCdWx6OGN6S2tmTWFvcDk4TU9Tb1JsUzF0QU1YVlVmV3V6?=
 =?utf-8?B?WHo0TUtPTXBCdE1TMnA2OGNjTEpTZEI1MjhEOHgwTXFHUEUwS2UwZ1ZWODFw?=
 =?utf-8?B?TTA4NkIrcjQwcnBoZEVsYWVhS2MxRGhzSnlDeHBmdjI2T0xMVWdlaDUwcExu?=
 =?utf-8?B?Um8xSU0zME12SkFOZVpSYzZmREtmZzRXR2NzRHZrQ09XRCtIK2dUUmdrNDAx?=
 =?utf-8?B?Zm1SNVYwSjZQU1pRUzJnQXhSZTJoVVZ3ZjJkL1BXUE9tVEdKbUtpYVF3dDdj?=
 =?utf-8?B?R1VRVkxPOUNGbzJtcGRIRHM2YWROZ3VBVnJoZ1dDYjJ1dUVLRzF6R0JYcW43?=
 =?utf-8?B?cEI1U3RDM2lRKzJOSzZrdkIyMDlHREt6bE1VV1NNL1IyQmZmNXdjT0cwUGc3?=
 =?utf-8?B?aklCdjlWRGt3OXpCc3phZlBFR0lPL2czRVoxZEZyS2V2SmV4UTV2VzJGR0l2?=
 =?utf-8?B?ZWRjcHdDaGJFQjVnUW5LQkloalo2ZjNQMS9aVi9OdVZoRGlHdlRjV2xtZzRI?=
 =?utf-8?B?UFBNNHA3NXptZTJDd0psUStKZ2U5L3VzY05MVStrdzd1aXljSk4vYjBtb0M0?=
 =?utf-8?B?dDFaMHJ0dTE0ellyajZRRmY0T1FiQk9oME1taU1hTXQ0MVBQZERic2RaL1Rq?=
 =?utf-8?B?QTMxVUcyWkhoOFNFRldLY3ZrdzBaMCtXOW40UkgrNEZDNHl4SnU4bnFiOVVu?=
 =?utf-8?B?SFNZVkhZVTc4TUViRUlySVJyMUhJWGE0S01lazRjSHA0YlNMb2dud1NZVHAx?=
 =?utf-8?B?akdzWmsvVXJMT0MwNVg4OWs5cnlqT3dQS3A0Z2xRcDNkdzA1RHVRSTVLSVhw?=
 =?utf-8?B?aHg4RFNvK2lNOUdlREkwWDNxVXhra3Y2dEoyTWREYWNYOTh0cEV4U25aVUlO?=
 =?utf-8?B?ZWNkZUVDdW1WYU91VUdEUWcxaUFjakc3V0F0VjJKRStSY0FtdDN6dz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: IS8Ee4UPh/qFsFsKS5osNNB6AZXu+/4ojb70e9NApmU8YEu4tkJ5oGdWx7bKxQL0l37MNa2Xx+jydYMoDgAmENppqm6FIRP2M+J5zvMWp1VQqEvu9DwvljZQC0j46e1T60LCStQhj9wYyTcFMoibbg8q5t9rAwy2PdMDsuvEJxE/LzD6JpADB30pjPKCoWPQ8ERh5JOpTgNOiJeQCINPtTvTG36mHDScqWpnybj+0/Fn2NJzunbj2IYyJkONIvf8/qoAGeV/UKM2Rtp2eZN5qEoUBi5n/K5RzHsrrjr7kMDvHXnPCp/A/rfK5tG/3r5Wzrjdt8WCbJWgchRYKDmwSw==
X-OriginatorOrg: cadence.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS0PR07MB11686.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc0998cb-0d62-445d-1283-08df51fcd2b9
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 11:50:41.8332 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d36035c5-6ce6-4662-a3dc-e762e61ae4c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rFdQLnpf4wppmlSvNZuTvHhzUxDZMLJjbBjDIioGr58I4veoBZD/890GUW+TOdIRPtsLxzyNaXzag4HoDiJZZceKPwNjHhwoNOgsiqpM06M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR07MB11457
X-Authority-Analysis: v=2.4 cv=Vte2kO2n c=1 sm=1 tr=0 ts=6b12a914 cx=c_pps
 a=RM5EPw/H4l4S9ahloXzS7w==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=Zpq2whiEiuAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=W8fx6O4W8wtO2w6lYej3:22 a=tuMieXAyK57eGGFK7xkD:22 a=P-IC7800AAAA:8
 a=sozttTNsAAAA:8 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=KKAkSRfTAAAA:8
 a=P1BnusSwAAAA:8 a=pGLkceISAAAA:8 a=Br2UW1UjAAAA:8 a=JvO64EORAAAA:8
 a=JfrnYn6hAAAA:8 a=e5mUnYsNAAAA:8 a=8lwiPiskH3H4erhxRKsA:9 a=QEXdDO2ut3YA:10
 a=d3PnA9EDa4IxuAV0gXij:22 a=cvBusfyB2V15izCimMoJ:22 a=D0XLA9XvdZm18NrgonBM:22
 a=WmXOPjafLNExVIMTj843:22 a=Qz6KxWHdQ2_aS5WpiCfK:22 a=1CNFftbPRP8L7MoqJWF3:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: GJd0P7mvy6aEAGsVRSpdD1uU42GETWs3
X-Proofpoint-ORIG-GUID: GJd0P7mvy6aEAGsVRSpdD1uU42GETWs3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NyBTYWx0ZWRfX3upMuAoMmfRk
 61n47qz89yO/jlbG9gAJG0xhw9YuHES9sbPwra/Pu5KgtLA3UXoUXsgIc4oMfGxXkdQeTaj7fuf
 WuaBoLJYINL0hBeB6ERU1ic8Z5jmM9yC0SIvf5ZYB0MEduseuQaL3n4ERR37+Zca806XdWyk5Eg
 geY1bTaa99xZW6YFL0jqiG1ptvwSrGrV3XDlDGoy/nG8reO1OtXJ6ef6PDGihrWqvfXVRUPyz0q
 xXOebY1f9M4uXE5kc55heku1khhaKDx26ls1AQCrp+Ll/l2cKv4U7oYzaLPPir/zhIFCtDR0xGH
 r5r1T7bWAjf7+s9aoECWuV7n5U+9pL2hImruZ+pSKX+NQ3+BVxP3cDktArsaUslNNTVQR5RXdAH
 v7mPOt8gQOKuOofBI7RDiYtxe3VKA533u2fdAdIUdzUG93GeMymYGfVv7Actm7xELwT/A61K1zb
 3PCzIgN91Cz8h8X/gwQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NyBTYWx0ZWRfX7okK6tm5lSiC
 np73Qlss8c60Q/6rIWKH8YVlHUULCpQlKUn5t+YiG352YmClFk40nq+XyAT8Iwb1GG0820zlAyA
 XZkxy5ySINCiHJt3k/ZLzrT3cMZ5e/9w95SLkLTaQFp4JKhkfi0T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_check_notspam policy=outbound_check
 score=0 malwarescore=0 suspectscore=0 spamscore=0 priorityscore=1501
 adultscore=0 bulkscore=0 clxscore=1011 impostorscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040047
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQmVuamFtaW4sDQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogQmVu
amFtaW4gUm9iaW4gPGJlbmphbWluLnJvYmluQGJvb3RsaW4uY29tPg0KPiBTZW50OiBXZWRuZXNk
YXksIERlY2VtYmVyIDIsIDIwMjYgODozOSBQTQ0KPiBUbzogTmlzaGFudGggTWVub24gPG5tQHRp
LmNvbT47IFZpZ25lc2ggUmFnaGF2ZW5kcmEgPHZpZ25lc2hyQHRpLmNvbT47DQo+IFRlcm8gS3Jp
c3RvIDxrcmlzdG9Aa2VybmVsLm9yZz47IFJvYiBIZXJyaW5nIDxyb2JoQGtlcm5lbC5vcmc+OyBL
cnp5c3p0b2YNCj4gS296bG93c2tpIDxrcnprK2R0QGtlcm5lbC5vcmc+OyBDb25vciBEb29sZXkg
PGNvbm9yK2R0QGtlcm5lbC5vcmc+Ow0KPiBTaWRkaGFydGggVmFkYXBhbGxpIDxzLXZhZGFwYWxs
aUB0aS5jb20+OyBBbmRyZXcgRGF2aXMgPGFmZEB0aS5jb20+OyBBbmRyemVqDQo+IEhhamRhIDxh
bmRyemVqLmhhamRhQGludGVsLmNvbT47IE5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0Bs
aW5hcm8ub3JnPjsNCj4gUm9iZXJ0IEZvc3MgPHJmb3NzQGtlcm5lbC5vcmc+OyBMYXVyZW50IFBp
bmNoYXJ0DQo+IDxMYXVyZW50LnBpbmNoYXJ0QGlkZWFzb25ib2FyZC5jb20+OyBKb25hcyBLYXJs
bWFuIDxqb25hc0Brd2lib28uc2U+Ow0KPiBKZXJuZWogU2tyYWJlYyA8amVybmVqLnNrcmFiZWNA
Z21haWwuY29tPjsgTHVjYSBDZXJlc29saQ0KPiA8bHVjYS5jZXJlc29saUBib290bGluLmNvbT47
IE1hYXJ0ZW4gTGFua2hvcnN0DQo+IDxtYWFydGVuLmxhbmtob3JzdEBsaW51eC5pbnRlbC5jb20+
OyBNYXhpbWUgUmlwYXJkIDxtcmlwYXJkQGtlcm5lbC5vcmc+Ow0KPiBUaG9tYXMgWmltbWVybWFu
biA8dHppbW1lcm1hbm5Ac3VzZS5kZT47IERhdmlkIEFpcmxpZQ0KPiA8YWlybGllZEBnbWFpbC5j
b20+OyBTaW1vbmEgVmV0dGVyIDxzaW1vbmFAZmZ3bGwuY2g+OyBWaW5vZCBLb3VsDQo+IDx2a291
bEBrZXJuZWwub3JnPjsgTWFuaXZhbm5hbiBTYWRoYXNpdmFtIDxtYW5pQGtlcm5lbC5vcmc+OyBT
d2FwbmlsDQo+IEthc2hpbmF0aCBKYWtoYWRlIDxzamFraGFkZUBjYWRlbmNlLmNvbT47IFl1dGkg
QW1vbmthcg0KPiA8eWFtb25rYXJAY2FkZW5jZS5jb20+OyBQaGlsaXBwIFphYmVsIDxwLnphYmVs
QHBlbmd1dHJvbml4LmRlPg0KPiBDYzogdGhvbWFzLnBldGF6em9uaUBib290bGluLmNvbTsgQ2hp
bnRhbiBWYW5rYXIgPGMtdmFua2FyQHRpLmNvbT47IEFiaGFzaA0KPiBLdW1hciBKaGEgPGEta3Vt
YXIyQHRpLmNvbT47IFRob21hcyBSaWNoYXJkDQo+IDx0aG9tYXMucmljaGFyZEBib290bGluLmNv
bT47IEdyZWdvcnkgQ0xFTUVOVA0KPiA8Z3JlZ29yeS5jbGVtZW50QGJvb3RsaW4uY29tPjsgVGjD
qW8gTGVicnVuIDx0aGVvLmxlYnJ1bkBib290bGluLmNvbT47DQo+IFRhd2ZpayBCYXlvdWsgPHRh
d2Zpay5iYXlvdWtAbW9iaWxleWUuY29tPjsgVmxhZGltaXIgS29uZHJhdGlldg0KPiA8dmxhZGlt
aXIua29uZHJhdGlldkBtb2JpbGV5ZS5jb20+OyBsaW51eC1hcm0ta2VybmVsQGxpc3RzLmluZnJh
ZGVhZC5vcmc7DQo+IGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnOyBsaW51eC1rZXJuZWxAdmdl
ci5rZXJuZWwub3JnOyBkcmktDQo+IGRldmVsQGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsgbGludXgt
cGh5QGxpc3RzLmluZnJhZGVhZC5vcmc7IEJlbmphbWluIFJvYmluDQo+IDxiZW5qYW1pbi5yb2Jp
bkBib290bGluLmNvbT47IERtaXRyeSBHdXptYW4NCj4gPERtaXRyeS5HdXptYW5AbW9iaWxleWUu
Y29tPjsgc3RhYmxlQHZnZXIua2VybmVsLm9yZw0KPiBTdWJqZWN0OiBbUEFUQ0ggdjIgMDYvMjJd
IHBoeTogdG9ycmVudDogZml4IGBSWF9ESUFHX05RU1RfQ1RSTGAgcmVnaXN0ZXINCj4gYWRkcmVz
cw0KPiANCj4gRVhURVJOQUwgTUFJTA0KPiANCj4gDQo+IEZyb206IERtaXRyeSBHdXptYW4gPERt
aXRyeS5HdXptYW5AbW9iaWxleWUuY29tPg0KPiANCj4gVGhlIGFkZHJlc3Mgb2YgcmVnaXN0ZXIg
YFJYX0RJQUdfTlFTVF9DVFJMYCBpcyBkZWZpbmVkIGFzIDB4MDFFNS4NCj4gQWNjb3JkaW5nIHRv
IHRoZSBkYXRhc2hlZXQsIHRoZSBjb3JyZWN0IGFkZHJlc3MgaXMgMHgwMUU2Lg0KPiANCj4gRml4
IHRoZSByZWdpc3RlciBhZGRyZXNzIHZhbHVlIGJ5IHJlcGxhY2luZyBgMHgwMUU1YCB3aXRoIGAw
eDAxRTZgLg0KPiANCg0KQ291bGQgeW91IHBsZWFzZSBjbGFyaWZ5IHdoaWNoIGRhdGFzaGVldCBp
cyBiZWluZyByZWZlcmVuY2VkIGhlcmU/IFRoZSBlYXJsaWVyIHJlZ2lzdGVyDQpvZmZzZXQgaXMg
Y29ycmVjdCAoYXMgcGVyIGNkbl9zZDA4MDFfdDE2ZmZjX3BtYXNwZWNfcjEzMF92MC4yNC5wZGYp
IGZvciB0aGUgVG9ycmVudCAoU0QwODAxKQ0KUEhZIGltcGxlbWVudGVkIG9uIHRoZSBUMTZGRkMg
cHJvY2VzcyBub2RlLg0KUmVnaXN0ZXIgb2Zmc2V0cyBtYXkgZGlmZmVyIHNsaWdodGx5IGFjcm9z
cyBpbXBsZW1lbnRhdGlvbnMgYmFzZWQgb24gZGlmZmVyZW50IHByb2Nlc3Mgbm9kZXMsDQpzbywg
dGhpcyBtYXkgbmVlZCBhIHByb3BlciBoYW5kbGluZy4NCg0KVGhhbmtzICYgcmVnYXJkcywNClN3
YXBuaWwNCg0KPiBGaXhlczogNmJjZjNjYjMwMDM3ICgicGh5OiBjYWRlbmNlLXRvcnJlbnQ6IEFk
ZCBzdXBwb3J0IGZvciBQSFkgbXVsdGlsaW5rDQo+IGNvbmZpZ3VyYXRpb24iKQ0KPiBDYzogc3Rh
YmxlQHZnZXIua2VybmVsLm9yZw0KPiBTaWduZWQtb2ZmLWJ5OiBEbWl0cnkgR3V6bWFuIDxEbWl0
cnkuR3V6bWFuQG1vYmlsZXllLmNvbT4NCj4gW0JlbmphbWluOiBDb21taXQgbWVzc2FnZSByZWZv
cm11bGF0ZWRdDQo+IFNpZ25lZC1vZmYtYnk6IEJlbmphbWluIFJvYmluIDxiZW5qYW1pbi5yb2Jp
bkBib290bGluLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNl
LXRvcnJlbnQuYyB8IDIgKy0NCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBk
ZWxldGlvbigtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNh
ZGVuY2UtdG9ycmVudC5jDQo+IGIvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3Jy
ZW50LmMNCj4gaW5kZXggNDJkNjAxMDJjMGY4Li45YjNhZTczYzRkNzggMTAwNjQ0DQo+IC0tLSBh
L2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jDQo+ICsrKyBiL2RyaXZl
cnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jDQo+IEBAIC0yMTcsNyArMjE3LDcg
QEANCj4gICNkZWZpbmUgUlhfRElBR19ERkVfQU1QX1RVTkVfMgkJMHgwMUUyVQ0KPiAgI2RlZmlu
ZSBSWF9ESUFHX0RGRV9BTVBfVFVORV8zCQkweDAxRTNVDQo+ICAjZGVmaW5lIFJYX0RJQUdfUkVF
X0RBQ19DVFJMCQkweDAxRTRVDQo+IC0jZGVmaW5lIFJYX0RJQUdfTlFTVF9DVFJMCQkweDAxRTVV
DQo+ICsjZGVmaW5lIFJYX0RJQUdfTlFTVF9DVFJMCQkweDAxRTZVDQo+ICAjZGVmaW5lIFJYX0RJ
QUdfU0lHREVUX1RVTkUJCTB4MDFFOFUNCj4gICNkZWZpbmUgUlhfRElBR19QSV9SQVRFCQkJMHgw
MUY0VQ0KPiAgI2RlZmluZSBSWF9ESUFHX1BJX0NBUAkJCTB4MDFGNVUNCj4gDQo+IC0tDQo+IDIu
NTYuMQ0KDQo=
