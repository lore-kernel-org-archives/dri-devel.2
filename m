Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B507D606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ihK7DCGr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IFyOpSL9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1799C10E964;
	Tue,  8 Dec 2026 19:14:07 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7870A10E964
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 19:13:55 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8IqPOZ145311
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 19:13:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 eb+uAvOtr65a63RcgQ8NRvCxR0a5fFQchlDrwYgNh48=; b=ihK7DCGrsp2BXMhB
 hVWvhFPoxrW/k3VxpDTININSwdvz1gZ0r4mJ7N43cKFO+VS0uY4NpEGF8moXjZ+J
 yb8zva8L2f+5e88T3ZoQt1pd4rAtEwQnDRHvrpIc/tdM8bxWtqOLJqA5fVRoYay4
 1bBkBVcsEef8X6THNeE88B7cIzpwwzKewbC+ZIXtWukXrAFbkKdIY0U9/1g71J1X
 tMambjChVXC2L5d+hrJ8MX3MI7YUbGZhVxzl5MF4VVRrrRchGF+PWSpzN50Vq30j
 BP6PYdOa1jXdOPknNMmzu0EHn6q+tZ/cPuWYP0BF7Fy9xtrWq0E+HxO8m8BNbPYs
 eQfBHA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3nanxx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 19:13:54 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b41f4ca1bfso135750a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796757233; x=1797362033;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eb+uAvOtr65a63RcgQ8NRvCxR0a5fFQchlDrwYgNh48=;
 b=IFyOpSL9wc9OOH4lfQuyYZTSP7+HT//PU4X+9Aw2h53R9a7aSxnngkOvb+wqy4Cz2T
 rbJ1M97RkeF/V2SRdgP2g1xUEBVfOkfbamFGHwBwUkn+C3S+nTRhpwHmX1np7I+0Hr6p
 pc5w2ejap/fuPFsjCmAeRWpn5wUGgDG1NABLUt2Noq7klKyoru3ALMb91+Du2v5bnSG9
 DV/DgiQcv55b+II6n8qJz02UMiuNMbNUurVuo2N56Z9QoFTncbHYq/WZq9AYRQqHW19F
 eHBydcwxA21feZLGoCg4sNKOaoF5D7gEkjI184WPSVDf6f9S+O16QtpV+I6l0cCy1WeX
 RSAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796757233; x=1797362033;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eb+uAvOtr65a63RcgQ8NRvCxR0a5fFQchlDrwYgNh48=;
 b=dbhNNOwOTpf77TIvVWRIU2COf3Gu8VmOwjBR9sMwzjZifdK+3fKC8VesrWw2xRYjO5
 WDN74kV1DaEm4qGUmuBFsirG39qfAR/blmSTQTsEeda6U6I2qkRyDQQXQ1A+tLs+8NHb
 eLZ4Z1/nMO4JeW0ZB5QfJCtR8PP9KKBpmSGGuxwjXTTMo81lf/+B0mVM0YUrEJL7gIQG
 pAQ+wMA1L00MtHT+I0QhvottJQEhIxciB/o5WDXNuvgV2yUMX+54aQpT1CnHTJqHpupy
 dMDoV/oyf8afy/2Rr19Ttcrme/izrW4QfIyv6C0Bp+Va2efl+8mKYFABluvIxpgSOOHQ
 ICpw==
X-Forwarded-Encrypted: i=1;
 AL+hErEWrWxtepzpzntnDMJMiETH11YkWR1c5+2fXWXWSxq3gwemiBg9PNCafiWKNMEkR4pbRCPcVS47ApQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGpAhpE4NzLHX7i2/wcLmhRRf7zKSCj9X3Y+1yCS+mQrZuMuI+f
 LnJeHtqgNVzFhBts5RedFD+grmG9F8/TEQ43yfhKJQGgUGkre4c83qJGVD4Lq1nWMEiySsBIzqX
 dR4INrXnQCJHdJY96SZOwPUCeMMAGqj+cU63BvbnyfKCTA2/QUftPcLd2vbLBHd7anmI8POA=
X-Gm-Gg: AZFdTZdXrr+TKOsfRSLIQNZOXcv49VUOgczY8C5u2GJquBg3ays/4tj5GNg9zmveSF/
 ahCT6wmp8m8Axg8EhI8ZUjsW3E8gl9teBgKUMxqJIo9bAWj5Mgi5yVVdrMwSqaNuWs2TQwBwmOA
 sUPlfBAbpOmIIWbAhOWW97uTi9FK/ET8vCfO0zc5QK92HHCABW1Mi5UtfJ/xlU6aT2V7aXprlrc
 CDoLLl3nxOxWgjiCYOM64IK6nLGXBugTMf1CIfJ9W0bcBT7AIP5DkPX9yMaW+LR2rE17KdoimhI
 ljm+gGkgQboxa1WU/mICyLL4x1yEJf5wwLW1/jZ4qx5Bn7CIECK7DoSvV0VOTUT33MzHl7MqBEB
 At64o/AGH3/Z/6z68Vtm8HVKIKmzrP7thZGi4DZ1jlTdWZXgpI+EeuBwjeJbAb4hpMpFFZQM=
X-Received: by 2002:a17:90b:42:b0:3b1:b66a:c05 with SMTP id
 98e67ed59e1d1-3b86f370fd4mr514871a91.14.1796757233500; 
 Tue, 08 Dec 2026 11:13:53 -0800 (PST)
X-Received: by 2002:a17:90b:42:b0:3b1:b66a:c05 with SMTP id
 98e67ed59e1d1-3b86f370fd4mr514855a91.14.1796757233061; 
 Tue, 08 Dec 2026 11:13:53 -0800 (PST)
Received: from [192.168.1.12] ([106.222.235.97])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b87163adf3sm158937a91.0.2026.12.08.11.13.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 11:13:52 -0800 (PST)
Message-ID: <09b40fb8-7f2a-4cdc-a4f4-c14beb4cfd4d@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 00:43:49 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] MAINTAINERS: Tweak Adreno GPU file paths
To: Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 open list <linux-kernel@vger.kernel.org>
References: <20261204191323.96492-1-robin.clark@oss.qualcomm.com>
Content-Language: en-US
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
In-Reply-To: <20261204191323.96492-1-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: VJv-OPIGDZA93bw5XTSF9fs41XlEeQPx
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b1856f2 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=5eIa6mayYxW3xQ4ZecIg8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=yTl08c2p5CTR7um7yOQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2OSBTYWx0ZWRfX+U+4zkcoH2cg
 vc8DUazqz70zVCWCf44AwNsCmsYYqGuF/W/ldUd9dwDuK5qaf+hDW3Nmo7wmEFKOWfLlwgze1s3
 PMGcX3WsXov92ORvnGiYHy59CSI3Khw=
X-Proofpoint-GUID: VJv-OPIGDZA93bw5XTSF9fs41XlEeQPx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2OSBTYWx0ZWRfX67zvwy4bS1hO
 Jpacw8r2grCvL9MulWgtNpRCkD4jYgPJRaq+pfnPljOsGkyPkMQUOPmJ+qx8r+kV1YOOPCizcXK
 kpFP9lcyTNUaFcIE87Pb/mUqnEefv9ufAZiE3/Mi4hLunMAcPwGtrVqxASSSZvRCmtt1yYt0Kzm
 997w4IAnBPfW0AvDUWLpjtGFhII11WvspBK7qbKM7P7uXotszEpyMPLYXRK69gKSHpR9YAKbG0E
 L5tSth82G1UL5rTRcDh87SRKjZ321kPy703sMvBYrjknYgSgLlUBGEq5oqZLz3OoROSWM5s5Asj
 c3LUc2st/z0PB/GcV5QIXE2PRb8wKLpD2EXDpL/mCgfIBL+33jD5FLJwz/kB02TqpEo2UImrfcE
 NSOZuX6AL6BsVgKIj1yRlc0VlZOidd0zGqiflfFpzhSAWiJU7/83PuVJXuq62ffvuRDEkHudenq
 CajzpMyD57rMw/uSOuQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080069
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



On 12/5/2026 12:43 AM, Rob Clark wrote:
> In particular, include msm_gem*, msm_fence*, and a couple others that
> are GPU related.
> 
> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>

Reviewed-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

-Akhil

> ---
>  MAINTAINERS | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 3091a3e37f47..ef2bdda8f44e 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -8289,9 +8289,14 @@ F:	Documentation/devicetree/bindings/display/msm/gpu.yaml
>  F:	Documentation/devicetree/bindings/display/msm/qcom,adreno-rgmu.yaml
>  F:	Documentation/devicetree/bindings/opp/opp-v2-qcom-adreno.yaml
>  F:	drivers/gpu/drm/msm/adreno/
> -F:	drivers/gpu/drm/msm/msm_gpu.*
> -F:	drivers/gpu/drm/msm/msm_gpu_devfreq.*
> +F:	drivers/gpu/drm/msm/msm_fence.*
> +F:	drivers/gpu/drm/msm/msm_gem*
> +F:	drivers/gpu/drm/msm/msm_gpu*
> +F:	drivers/gpu/drm/msm/msm_perfcntr.*
>  F:	drivers/gpu/drm/msm/msm_ringbuffer.*
> +F:	drivers/gpu/drm/msm/msm_ringbuffer.*
> +F:	drivers/gpu/drm/msm/msm_submitqueue.*
> +F:	drivers/gpu/drm/msm/msm_syncobj.*
>  F:	drivers/gpu/drm/msm/registers/adreno/
>  F:	include/uapi/drm/msm_drm.h
>  

