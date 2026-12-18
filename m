Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98125606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jLn6Umil
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04CB010EA71;
	Fri, 18 Dec 2026 17:49:50 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F89910F1D4
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 17:49:38 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFtxlH3034865
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 17:49:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
 DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
 J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
 +LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
 HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
 SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
 I/NwdQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp2rn5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 17:49:37 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-389fc8cd3c2so2602079eec.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
 b=jLn6Umil1gZ5gZGcbrH4Vcl2YPJeB0htSKZ67XVH82pSE0jyqDWdWo/oMNztE+0Y3z
 uX6PXTaR9ASX691enak86W9QuRWfD458H00Cj6YTLDxT0v2V7KJcfbgoJep3R9spyjhr
 0wi/K1CnGtWOnQZYqImA5lRvJbErJrz9hx2XrG1JATxdGohPHksKuC0k/0g5p4ZHmqxY
 fV42/V6DJkAS6YmAIcblECQt6n4pPR+jfZk0p1NFRtOQ8vlLh+sLJKxcV13+3TBlxgYk
 B+43yptkOdamSnmUq9xGtWSUlhw/r/PxtQJc+VvKbVN84cNjb6jEQERM3mdLFizF7qah
 1y2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797616176; x=1798220976;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
 b=w5aN6JkxLvEyoUItgWMlQzRG1A7zhu9gSkawOJ3ANh8VSlmBOD6k7AHwS7hkyafp7A
 s7xl5MhScXOO4OnD/345luoeI1dz5tpxQ9GALYnK7VxftbD5jStSYg11ofMPQxHpanJy
 la9N3utEPbvGJE5RsZq+Zf/fN5O72wBfOjGbEoCZBZ4BaPRoLx4GhqGhway5zNBxIhZ4
 ve+NS1gY+my6zWjGMjy9FgUVx1AwPeXomVtD17fTNGNd7PqIt3QOyw7PAlvWdMmhSoXk
 OqaGLa7yiEZynp4ItdqjLexxWHzaDybqins0BdM16uPiJ7EInKpxiy+9OPc1BLilT3Hb
 R66Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHe5AZmb1j+vO9w7i1UdArVC5MzTa+HMo+qBiyheeaetHULLsio2GcddWCprV6WRNJYMsDNZCaBgVY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEiofuF8pjfd9LcDtNFpY5+8w+FIrDWK8TOUYh8Lf9f6Y/vE3EG
 cGkIIJ3x/UKsDusEb5QmkB/ucC7ZsBtb7swupVtX/lhFZwv/BpRTXHZeM5+hoZmSeN0hC80ytvd
 6z62VyEjlc0LVG9/omuwUvVOuoYgwOLE9pzqqWaoz2XyHmbg3lKNN35Ir+3nme4VqxY5KkhU=
X-Gm-Gg: AZFdTZe1ch16Tlld5RS+amLBQ2DpgBPkMrtFWoA3ksqa7Zffj3nFG+jPL+Zc1eOVmMv
 jLQ0SWlr1/KuxwJC/ZlRc3AjJDzMVs+NNOwslX/Ze3ajqmLBJICITH5W3Ou1vLRizznBJjcmQVO
 eaU8hBsbU4T275jfR4g9Di8CtInomt3yz/VHDzA+C7qNmhWCZdQqThyl5ASLR0KmKg467q9ht5h
 McRdY5DRsBrAJmQkMEYvMVEWJoHWS4qjmAn/aiW2GU69NHLC86A6nE2um13+d4qMsr961rikm0b
 mx10WUpj/D1NTIgUIvkTuTXef2W1lQdSL6YbgHAkhFfPsfsLPB4zYw9T90x5LoqSPVATSwXwOdP
 dGJs9cg/GU2moJDMf6TrmgeHXcTrYXioTThG0EKNTT6K0RSHaiikSVM5k58QGeE7tZmGZpjCyG2
 UJrA7KFkOfRc+y9GTaZtJY046DhiVhirfKvg==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id
 5a478bee46e88-38a72650d55mr8010665eec.28.1797616175946; 
 Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id
 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314; 
 Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net, 
 jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
 vishal.l.verma@intel.com, djbw@kernel.org,
 karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 ogabbay@kernel.org, yangxingui@huawei.com,
 James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com, 
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
 linux-crypto@vger.kernel.org, qat-linux@intel.com,
 dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
 kvm@vger.kernel.org, virtualization@lists.linux.dev,
 intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
 kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7Gm9jd6JzciCyIPlwsZFiGrKDOCi6MSG
X-Proofpoint-ORIG-GUID: 7Gm9jd6JzciCyIPlwsZFiGrKDOCi6MSG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX9UL0krfQ8S2U
 Z1kW/ApD2KPvc02i0L6KbEaM7xWgiA08YeHf/XwyWddJ2Aya1cyoLYj73ONVN3E9QHPqtL7N8RG
 xNGfbcIPuQzr/0AkB7THuGz7T4uPR6uwBTK8Q9S0mNsxd27g0S+CnjUliQpxQcTZXtQ2ostXdSQ
 gKBqs8VSnDLrBI7vF2ufM7rKva4i5VViC3zpaJhJZM5yKOZIdSEXiOCkmjqHrYq7kYVzgid3V0r
 1LzPuA7/FMMkdjHJ0oyZxWPkX3euQwGdc60A9ZbKZhl/spx8jIpTwbh9FzPb3LS15lpDbAMxp8N
 4hHtIXbNadSW6uN3TTxIZDphbMuSmJFlOpN8qxK/um4ldXiWSQSURQ1UZ+eUlI2M6Ndh7v8kEOg
 QE1H8uSdZ5jfz+zIVyi4fNDsItA74Rcd/OFylBRwPlwpN+Wf9HKnCxfpu4pLrBwKyaPdjC7BiDg
 VqVWjIa3jmjxBD6eQnQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfXz7WBq/l7IzU6
 FMHi86IYjUD3OTZ/qcMAY+8Md1LPIPewPCPbkMEXIGn+MRk3VpRr35Yb0+uAWvBBvqPQ2qOMeZ7
 v8sUTEVHVF0Ibyd/8vqhl2Qpu9FGea4=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b257231 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180070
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff


