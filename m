Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EBD606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 03:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eyF1ze6t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OsWssHGo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EF7110E06B;
	Wed, 30 Dec 2026 03:28:01 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EFD0010E06B
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 03:27:49 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU2Z2xs925667
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 03:27:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=; b=eyF1ze6t3AznGipx
 3YPOR+y8aLjgkOAdEbwc9adAxKlPQnPxNjZvJPv5MgjfzQyVZGEcg941D6ENdGln
 n+xwG5UNXG9i6eEwjF3WgM6Qb8bdJsdXzil/enwhhAVhDvkJHX8Ucrs+zotha9JJ
 en0T2DxPg1GnD4bJqHiY6SL7eWnDXestcK4ZFD1U4VVGR94brk8FfXThvBsITwoN
 ncsXV0BCsuDJhz1MHXfRtxQNZCQWl9jW/gbZMTSo9FIh2vLUdJCtAODhRPAkmbKh
 xHY2EaReLt1nO2Hyn3VWyC77x6L8bGRr4UFAqEahSoWalOfDf6R6D0WtOafFY+th
 JB2jOQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa404w7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 03:27:48 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id
 41be03b00d2f7-ce1316d6d59so7174905a12.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 19:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798601267; x=1799206067;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=;
 b=OsWssHGokwf4zIREXXL8cfDlGmPuYU8Vg9Dt7GyAttmb0qXmg/AYEjuUjiOp1NlWiR
 9wVhtTohURLz9JsmgpFuvlU74PCKBThaydFq8ZukQBsTsVi40sMTROSLVbY9Zs6T0x3V
 xPf8WITHPLlzPcMU4wxINPISMwezn2pMmeejynSzdp9/xdgoeJtVcxYr7EOZ8xdYuJFH
 79XBxcIvKPMu2oyib8lIM3OS3ZbP+RjLc6kEy6EpZMdFA/RtMigRW2O0t5yXU4Wj/X7h
 sSLNXIycFUACgNNQ7lE9j3JiH/+0jby5bolCCQ8tL3wTPby6XXZN2P7tim5ZjL7S9rL8
 ZfAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798601267; x=1799206067;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=;
 b=h149EMUjiXOs6BcZCd/HuRAEsHYJsvy2VdIN3TOwZw+FOCbnSLPxzWLywgCcFFUZQc
 U39XGosDHcogUX+MkOiJlhm2AOpML9ZysC8M+uwMTeC8BWSDVn9W0szqQ5Uj9o5cy98p
 jWsJhsk7PpuhTiYhfv6C888FRU37IiIxYgc2fZWtDUzfUoAKwa5KMgQ29XuH0LwOGExy
 BJ7QnKbjbLPdYseC4DufcJJM4RKweONCslJwNNVtADRNoqYP8Jao4lHOZX6x/wLByoyd
 Fdz/5aFiO3WJ5U099KJMDONzhEz6RlQUAmXWnF5Rp5cvDSHrAyeZYU07JPNd0z8eQOUj
 0i6g==
X-Forwarded-Encrypted: i=1;
 AL+hErEUC7Irly35W0/vZXpf6fHqJu9Dx9VAaWLWSJRBWXY6RyN3M5aEZlq20T7MstcZg/1Vxcn/JM05T3s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGz9sCYzlxg3I1oUqogpD0o/rV1dYPDH+qWYikd79rJDO+oxvdO
 IVhJgiambGq1YR69p8Y8Q1nteZ7cxYbUnZ4LgeQ3ImrJJA8twQlrj6FoNwdUuupNLhx54KhnOPe
 BkX1qC91VBi49RFIBR/2wA7MhZktlJjY7Thxa6UoNuB8kGoSnXRNwub44GoCdaUG0M7Q83rY=
X-Gm-Gg: AZFdTZfg4K6Skpeh9Un/ftCKin4PUfHG729MDDkFoaaBEd7R19Qex8aOYrEBT2l7SWS
 nLEyiWHKWHu4W7kv96Aia3rgc9EhodAkpEE5ok5tt9vSPbqk58ynRntqzcHMf6FmT0Yf6M8BBaF
 frd9SD9zfdD4JNHCMcn81BnvqvFjCGTa6G3OYUhY7HlQooy6FN9aK23fXPqZAUsE9jmk5LNYbHn
 awLGrA2zoOgw3KWSV9wxS/5nZ5Rw15xv1Fdn4YFeSvfKBT76IYTfHapxYDX58Fj+MicuhiY3FE5
 TMsShgVB8YDHBirm7JKYumZ6ic+tPkI5cZygE4L6jM92PMBLTSHbFTpUSapew23sy1TIiHqZKeO
 VczidHj+pTA/rcozq8dXGUbGe2xw/20o6OtzX/pwjaIWbOZD41YMBw/kes3/GQX/aZw+snpvMFU
 mCKeOZDxEleaMu+uNXUt0n4FPp8YzaxYPnvNOgZiE=
X-Received: by 2002:a05:6a21:6116:b0:424:7416:6dfd with SMTP id
 adf61e73a8af0-430de2f0266mr24042018637.62.1798601267495; 
 Tue, 29 Dec 2026 19:27:47 -0800 (PST)
X-Received: by 2002:a05:6a21:6116:b0:424:7416:6dfd with SMTP id
 adf61e73a8af0-430de2f0266mr24041988637.62.1798601267064; 
 Tue, 29 Dec 2026 19:27:47 -0800 (PST)
Received: from [10.133.33.41] (tpe-colo-wan-fw-bordernet.qualcomm.com.
 [103.229.16.4]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce43c12aed8sm17046669a12.27.2026.12.29.19.27.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 19:27:46 -0800 (PST)
Message-ID: <68550716-844c-4eff-8135-c1a2a909197b@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:27:40 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/5] iommu/arm-smmu-qcom: use identity mapping for X1E
 Q6V5 in EL2
To: Chia-I Wu <olvaffe@gmail.com>, Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org,
 linux-remoteproc@vger.kernel.org
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAxMyBTYWx0ZWRfX60U6gW/DWa2j
 kc6QNXb8We0DyK51/+1Z8domHHvb/gyfqN3rDZHtSF5QbOo+pfG2TgaHrJ79bA5CArSKA99JW7c
 Llrksyrpwl0B9sALFWO6qxBYxSZDBXQS7IYgEXvIL204uIOHgrJH8a+ys4POSLKBWV9ngmcMTED
 5qyZB98da7o2c76IhxS4/OW5EG8JVVT8gcY+semqCkn3Z0KHbL+eCedzwnSg1VIXk8YNpKHSrd6
 BovLlcax4M1s1AkCRxWY0eh3j2zyScP8ojRsTD7+xvT4h4zh3CzGOeKtxmuvQ41s1zH2yVkA+i7
 B16GKPvTZGTzegA6RAO3t2zSX9wa79Caan1KbiPCKVi7Cq1VFJnV4Lz0AVjFeqFM7QGsbWUYUOO
 Eo8+hFKIQODzeYAgZQckFHbj0YvDxwXKv3wbpDxL1vFhehxDfkg1xFrslXlRkBcJqr9xzNRc3IF
 O4FjpF1n0oSyO9ciFdQ==
X-Proofpoint-ORIG-GUID: G4xYa6GLGDfeVUbw6hn2GwsVJ1J9PTGH
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b347a34 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=RW_WBB6k_gAAaxkNOjcA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAxMyBTYWx0ZWRfX5m5pe0GDX7w3
 XwMxLCtkVyJao4+1VhjBGbWs681KlxCamc5bKaIYTNJNP6VGVoFbIZWy1m6AEHpPWSWaWN8ihnL
 oY8/rSqLywTTjYjzsg+TCyBomiTwAco=
X-Proofpoint-GUID: G4xYa6GLGDfeVUbw6hn2GwsVJ1J9PTGH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1011 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300013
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/29/2026 9:31 AM, Chia-I Wu wrote:
> When in EL2 but SCM lacks QCOM_SCM_PIL_PAS_GET_RSCTABLE, we have no

The code doesn't check EL2; the condition is "DSP has iommus and
firmware lacks GET_RSCTABLE".

> choice but to fall back to IOMMU_DOMAIN_IDENTITY.
> 
> Assisted-by: LLM
> Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
> ---
>   drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
>   1 file changed, 13 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> index 583bd58fc7b5c..3a743ce3d89ce 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> @@ -436,6 +436,12 @@ static const struct of_device_id qcom_smmu_client_of_match[] __maybe_unused = {
>   	{ }
>   };
>   
> +static const struct of_device_id qcom_smmu_pas_client_of_match[] __maybe_unused = {
> +	{ .compatible = "qcom,x1e80100-adsp-pas" },
> +	{ .compatible = "qcom,x1e80100-cdsp-pas" },
> +	{ }
> +};
> +
>   static const char * const qcom_smmu_500_tlbival_errata[] = {
>   	"qcom,eliza-smmu-500",
>   	"qcom,glymur-smmu-500",
> @@ -617,10 +623,14 @@ static void qcom_smmu_write_s2cr(struct arm_smmu_device *smmu, int idx)
>   
>   static int qcom_smmu_def_domain_type(struct device *dev)
>   {
> -	const struct of_device_id *match =
> -		of_match_device(qcom_smmu_client_of_match, dev);
> +	if (of_match_device(qcom_smmu_client_of_match, dev))
> +		return IOMMU_DOMAIN_IDENTITY;
> +
> +	if (of_match_device(qcom_smmu_pas_client_of_match, dev) &&
> +	    !qcom_scm_is_pas_get_rsc_table_available())

Why SCM directly rather than qcom_pas_is_get_rsc_table_available()
from patch 1? If it's probe ordering, please add a comment.

> +		return IOMMU_DOMAIN_IDENTITY;
>   
> -	return match ? IOMMU_DOMAIN_IDENTITY : 0;
> +	return 0;
>   }
>   
>   static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
> 

-- 
Best Regards,
Yijie

