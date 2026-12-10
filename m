Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E919606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CpGsAxnP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I7MA9YaG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AC431128B1;
	Thu, 10 Dec 2026 08:38:01 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E28E1128B1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 08:37:50 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BA5xuEI237506
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 08:37:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 6xka3lh+IZ7wEhIN4CJbqdeR4jNeuUrTzsHa1UuwJJU=; b=CpGsAxnPxsJ6q96R
 H2J+b+0IqwznvpsC7GfW6ZAWqq2diH8W4Jd2E2A1p/nrghxSCD3fYglhcIXJc/c9
 8ZnD7oiV6MyOz7M9skeh86QB9ngKxfAuA6M5qxouR/bQOj2GXpeUSUMO7z1mvcDl
 zYPJGmc/NeRhIsp/jk85QMLBjtn/YnuTdVb64q8c6ndReueAnPyVwDtl/KMQjoje
 QjyexRRsHUIOHBDAzQbtSuDal1y7mJALiCB+Tz5/BkqlFXh2YfIL0OYBcSC8a9ya
 minMRfvNsAjI6fDH83Klsfo9dovTc5hgpjYh7PwvKzcFdHdqYbbSZmh2pQcG2DLD
 e6dO0g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqku9b-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 08:37:49 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b5c5797c3eso1883241a91.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 00:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796891869; x=1797496669;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6xka3lh+IZ7wEhIN4CJbqdeR4jNeuUrTzsHa1UuwJJU=;
 b=I7MA9YaGGYhRzltop1CZVGLsOYt4pPFuLNrcYTInx8ySk+3f3We8eBxLhDV39AtTdX
 zePuk4J8By+8MYLsNcVNYfyVprYxf1v4K2qJ4YHj1DAtSH6Oqwyzn6JmtF32j968Zjrw
 6nwflQInZpNatJlF7GmLZh3xx/t+bL42EJ9LJK7BOZgJaeSbf2odEUy0usg4Gs0/L/w6
 bqFwuYzC4ZudaiRT/sMDsH5cQYxONLP71q+jcqDucDGNJRtWx1+ke0f8pcL69qtr07QW
 wS95C5qQunvZ/fjXnPrsIKEhMIJn70OGMJUPjPsc0fC6Ygm+8qtbRvn0/V9WVICOj2lQ
 6pFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796891869; x=1797496669;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6xka3lh+IZ7wEhIN4CJbqdeR4jNeuUrTzsHa1UuwJJU=;
 b=gFJ9CjGif0jkh1S7Sm0yBy7fNsufLCnw4CNwj5bpFmvawTVFtIhcR80n30boqcs+U/
 7RZ/0ytqV4hEY+xsMZyUjmpXSVFjXQEkpwRxsc4L3EvoHBmmuMNQ5gw59LyYNM5Xwoba
 Sm2XTjSayHDZY5mRG6lPYzQU396aX+bCzdvKj8E+llkXXSEo3XNs7mlvmDOgHkqJyc0x
 j7cktsz7isD6TuuUgD4XoHp8lOuvBag14aGXm1Fu6WE1y3+p4dHmX7h8RPwj8OWSJMuv
 yTz7WOURzibZpe9bwxpuHAqjFCzGYyCEk9pb95jG7p4qXyDq0tFZSUaCEKROvXEmEE4e
 bQGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHGTmBsXQjcRSN/zKhWQBLbSINrnMftrFKdnm3F+F/68KQGeZzZepiu8LjJiqDe5SBSgp2WevSOj+A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGTi6jDZmyzkbuJvPOs68blfc8R/F4SJghIs1G+A4ZJuHEilOEc
 RTcDbsVfcCMNc7v6InDEOVNtM9G/KFUDHk9rSPoXmTOnWePW+wKxJcLmkkRAuGj7oPjVN8/c6GN
 iewd61qIWB4GRLILbF/fzlMCn8bOi5bq5+QpP9PdYQPQzG9uJa3eZE04CiQxYVnSBG4f2aDs=
X-Gm-Gg: AZFdTZe07pxkyaPxkS7r+6fYnqQg9YfJeTZJD3ThCQ9VqPwcpRhdhrH9gOyoXkM5mdV
 aO73cZC3Q5+TjvXQj6oUA1l24yWebZnlBOsaOO699VBJD/2DEUrRDZ//2xcGDtPg+6/PuGmu5NZ
 sLD47xI9QddqHcTvjwjLUTvaQyoIqnZ3NQfXyXLFlEWhTsdX5PeEMH5GWv84IzNqgTs2z/P5ZiT
 mH44XkjG5NlLQ/F33beLFlbfA2m60aDxlp9j0kYMrD96rMyZDhgpnbb9s7iftlFoy/uQYm5AKqX
 eYEx0YOQzHjAywd7dUElIURaPHtD4wEI85ZiawmS0jEFh/dBkMZVDe4K01TZGTcqL31sUj7c2xf
 eZuLStfQGl4E2wHQOsImXxFiNaFQmDu3rQrKSF/YAR/gzxYmv2CzkOLSfr2ZkrVJYrdsHPk3EQc
 oTYo0=
X-Received: by 2002:a17:90b:5688:b0:3b5:32db:116 with SMTP id
 98e67ed59e1d1-3b86f310e2emr4836237a91.27.1796891869100; 
 Thu, 10 Dec 2026 00:37:49 -0800 (PST)
X-Received: by 2002:a17:90b:5688:b0:3b5:32db:116 with SMTP id
 98e67ed59e1d1-3b86f310e2emr4836221a91.27.1796891868611; 
 Thu, 10 Dec 2026 00:37:48 -0800 (PST)
Received: from [10.204.100.22] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3fc1fasm33896555ad.68.2026.12.10.00.37.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 00:37:48 -0800 (PST)
Message-ID: <f61397d4-f932-47cd-829f-bf773c2396b2@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:07:38 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/9] media: iris: migrate firmware loading to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Mauro Carvalho Chehab
 <mchehab@kernel.org>,
 Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
 Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-5-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261209192451.2978605-5-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a64dd cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=IPW1HvjAi2Ybnx4YxLQA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: 47HhdBmEKFT7-i7A48XxmOUr_R84klIo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX7ISgb9OXGjSN
 0KiccHW1AotXZ6GVaaFGzOxW35sRmjmRXigkhopdS5wwGCzHMZpZ8SzIwiHDNKCUPGeUDOqHzQN
 irVzjGnCf/Ch2/8eSgNvRiWmXLrMD/o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX5/hHOTAzqGl5
 Lu0hYnO7IYRWdFrfDxbHrHfgnf403jYilsWioG0dt2jqwE1UihEiGbQV/byc6yRuOM3ZuKzn42U
 DmqmhwfwxZzo4B+suyGpshQwKA0DDgeeCg15beYlZVIR4n1wEywKV0WdrNXdElVKKDbGuUiTH8J
 h7epjJyKfxAfteJyz1pLriOP8StNwqwAUBUbADdsjz9X3Jx9zx5LgOUcedRfktROa1A+VwzGzHK
 cSZdarwjmo8jd4tHjhSL+PoZLoE5gz/CxX9NWE8YfVauT3V6tyKk29m4ZX+zx6Sr/3z4KNGj2Jl
 9vhrPfU/EHmRu/zRdLFe7QFKZLrVDEtnSjDeONIhFT276FCuqZLqQ0J4eYkdXlEegoC5rMyGkMG
 Jt+a9ROuKMwgLzQk5SmniMpzS3pU58DZwXH5pr+pW7nINbzQtcVN8M9oOVWDrNENFHkL+ot0oIo
 GBSnw8q2bDwtWmYCDQQ==
X-Proofpoint-ORIG-GUID: 47HhdBmEKFT7-i7A48XxmOUr_R84klIo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100034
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

On 12/10/2026 12:54 AM, Mukesh Ojha wrote:
> iris_load_fw_to_memory() calls qcom_mdt_load(), which bundles
> metadata initialization, memory setup, and segment loading into a
> single API that does not expose a PAS context.  iris_fw_load()
> calls qcom_pas_auth_and_reset() for TrustZone authentication,
> which is the intended behaviour. However, a new
> qcom_mdt_pas_load() has recently been introduced that works with
> a PAS context and can handle everything qcom_mdt_load() provides,
> along with additional functionality such as shmbridge creation
> and retrieving memory from the shmbridge buffer when the same
> remote processor needs to run while Linux runs at EL2.
> 
> Embed a struct qcom_pas_context directly in struct iris_core and
> initialize it with qcom_pas_context_init() inside
> iris_load_fw_to_memory() on each call.  Replace qcom_mdt_load()
> with qcom_mdt_pas_load() and replace qcom_pas_auth_and_reset()
> with qcom_pas_prepare_and_auth_reset().  The
> iris_detect_firmware() scan retains a separate memremap window
> after qcom_mdt_pas_load() completes, since it needs to read back
> the loaded image data.
> 
> Reviewed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_core.h     | 3 +++
>  drivers/media/platform/qcom/iris/iris_firmware.c | 9 +++++----
>  2 files changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
> index 3e4cf652bf39..01d1e4377812 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.h
> +++ b/drivers/media/platform/qcom/iris/iris_core.h
> @@ -9,6 +9,7 @@
>  #include <linux/types.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/pm_domain.h>
> +#include <linux/firmware/qcom/qcom_pas.h>
>  #include <media/v4l2-device.h>
>  
>  #include "iris_hfi_common.h"
> @@ -82,6 +83,7 @@ struct qcom_ubwc_cfg_data;
>   * @inst_fw_caps_dec: an array of supported instance capabilities by decoder
>   * @inst_fw_caps_enc: an array of supported instance capabilities by encoder
>   * @iova_state: a pointer to an array of dma_iova_state entries reserved for restricted IOVA region
> + * @pas_ctx: PAS context for firmware authentication
>   */
>  
>  struct iris_core {
> @@ -129,6 +131,7 @@ struct iris_core {
>  	struct platform_inst_fw_cap		inst_fw_caps_dec[INST_FW_CAP_MAX];
>  	struct platform_inst_fw_cap		inst_fw_caps_enc[INST_FW_CAP_MAX];
>  	struct dma_iova_state			*iova_state;
> +	struct qcom_pas_context			pas_ctx;
>  };
>  
>  int iris_core_init(struct iris_core *core);
> diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/media/platform/qcom/iris/iris_firmware.c
> index 16e19c65c7ba..b0f07a9e5a05 100644
> --- a/drivers/media/platform/qcom/iris/iris_firmware.c
> +++ b/drivers/media/platform/qcom/iris/iris_firmware.c
> @@ -200,6 +200,9 @@ static int iris_load_fw_to_memory(struct iris_core *core)
>  		goto err_release_fw;
>  	}
>  
> +	qcom_pas_context_init(&core->pas_ctx, dev, IRIS_PAS_ID, mem_phys,
> +			      res_size);
> +
>  	mem_virt = memremap(mem_phys, res_size, MEMREMAP_WC);
>  	if (!mem_virt) {
>  		ret = -ENOMEM;
> @@ -208,9 +211,7 @@ static int iris_load_fw_to_memory(struct iris_core *core)
>  
>  	memset(mem_virt, 0, res_size);
>  
> -	ret = qcom_mdt_load(dev, firmware, fw_name,
> -			    IRIS_PAS_ID, mem_virt, mem_phys, res_size, NULL);
> -
> +	ret = qcom_mdt_pas_load(&core->pas_ctx, firmware, fw_name, NULL);
>  	if (!ret)
>  		iris_detect_firmware(core, fw_name, mem_virt, res_size, desc);
>  
> @@ -232,7 +233,7 @@ int iris_fw_load(struct iris_core *core)
>  		return ret;
>  	}
>  
> -	ret = qcom_pas_auth_and_reset(IRIS_PAS_ID);
> +	ret = qcom_pas_prepare_and_auth_reset(&core->pas_ctx);
>  	if (ret)  {
>  		dev_err(core->dev, "auth and reset failed: %d\n", ret);
>  		return ret;

Comments addressed.

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
