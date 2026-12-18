Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC07A606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A16wq0wi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KG3ClSGg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50E2210F15D;
	Fri, 18 Dec 2026 13:25:45 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CB8D10F15D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:25:33 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfown2454362
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:25:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 wdqqofH2coHS0cGo6a3b6lvxYBPw+BIxSYKj1mGKtEw=; b=A16wq0wiEDC7yklX
 CvZCQ4rBL4if0yE+F1KEo0PRUlZY/OVdSkLUog2qk3m+oFr+5TDY1gWbI4LmRPus
 guB4zry6xSV08ZiAfx+JKumJAcp9mjq4cBI4Yq8+8rcke7oLeRw6khLQ2wZUExx/
 yBnyWMU56cwVs8xZM1ItOnIM/mf4G7zOwn+06RH4a6VznoEKLbrGfUGmbClxitIZ
 J+QYYEGemaZV0SawRzNth33KL6OBmmovfmG58XS7QkrutYkY/nqGC2Yta3cbIe0y
 has4sWvt3A/ZDscH/+Wrc8b2Lgi76WQmwGI8o9s2YKCodrayrx45xagSbsBzDHno
 cfqu/A==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1q5u-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:25:32 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id
 41be03b00d2f7-cdebc913d7cso1507915a12.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 05:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797600332; x=1798205132;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wdqqofH2coHS0cGo6a3b6lvxYBPw+BIxSYKj1mGKtEw=;
 b=KG3ClSGgf/FAZHvHU0y4/4cz4zBQtu5gazH5rN94HC8oGw6VcoS7ujIx39RqcX427o
 lAS42qzSZm7kPJ4LlmOemRM2+TZQfeGEsOOnrowSvccoPd7q+QCRbVcQRB15uLgIh//5
 6nF8QcTpM6DSOU8Tj1VMCzdpAkjeLzYA8UUsT4ZIweZUvKNnu6mfAbX/kPpo0AtXoUY4
 ZedBZOZ+vDVsc4YuziZLZD1ZjN+fN0BeiKuiuBbaASidBKuHzkeEhimcb/LDrdLvuyRA
 muT9DWKT3t5ZnQbU6xSH7B0Ql0Vvm6LPI7Hrtq/CC9ws2awqTGsRirtWIDOY6h+7GTFy
 WtMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797600332; x=1798205132;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wdqqofH2coHS0cGo6a3b6lvxYBPw+BIxSYKj1mGKtEw=;
 b=jxm5Qot0BSME9JIA1SJKH69FlGgw/GZb0Jl7sz+V5AY8mvVQK8OPhNOc2dUuaIzDWA
 R8bOfwjP59QguxNGKm9aQYM2HVV5vqOf9y31FAa9ye+H9fKGIbozOCZq74l+iJyIbsCJ
 HzeJKLV0hpo0tqUm2nix1ySvncmC9vvnS8SGw48eazQKqwwB26a1h3AxMQOVOF9eyL5i
 sTqZKMDp6Wi2RereMLYHLUjRvSC2DbllByHO9R33wt7z1x5ydwLZR25zMLR76vBU7jcS
 7hoieeY2tpw9QxO5lVj0dmeyPy37MXHnC2ao2IDBsNZ/XhOm85tYu23YusfUFpw0hCbg
 d/3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHemao6TT6EsKn+EKZ99/kt8fctTWzMaDs9Pm6FPcOPtNYN5TMgl5LTZ1vqqfvrw/8y++DzUoq2MIE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uETtYsNMVn/WvFV+pFTz+5cyWGL1di89VJ3/w407rlIG6VTcz8/
 nq8kNV0PsZI+RESkg4L6LDZgvff7RSbRnBUHq10+rPmzjYIdbSVOCIuY3UrLlA9ZOxiWjbevF8n
 xgtlawiE8CIKcH9v1dbQ+4DgzcxzDGNAClHKdfkctZF5CVIn/zE5FieKTzoRTskMFw0wePWM=
X-Gm-Gg: AZFdTZcTABr1VKWVwACptRisx0+gG7to+HlmgYlwwbFz73rdTa2cn641bkW0sfi23Pe
 +AzXR5Xw4APEPfqzrx4sJpsmepZabN4TVpRFJyn1SuD5FJOw4xZMDXuqzwFMmrKbKTDz+R7+GT+
 0If+vrcFylXHswd0JpGELT4wh5Dg9vpq+QjY+Whc20zagfNTOKFxa9gqIbb7aGqhpKrY3cGk3Wi
 1YwvV6XFy5MKiWKmtgoJywj4pcPyd35EQLJuI+L1MPXi3NvC6ObD0Fsd4ZhGbsi+UprxOWFSAyX
 7QabuIo0/TkO18PYfxG1F18++LKsQBWRfkeJ+Wej59NCx8O3fAdWSSsYxi63+V4hq/poPeJtwpR
 Q46GJZCRkJcZMKN2gXaNe9BqK9EBek5JK1GO3DiqjwHRZiUI9LINiYdaI6Swd00iH6+cgsduv4f
 i1Jzq08uNKdZoD
X-Received: by 2002:a17:90b:4cca:b0:3b9:732a:576f with SMTP id
 98e67ed59e1d1-3b98f67934amr1587536a91.17.1797600331548; 
 Fri, 18 Dec 2026 05:25:31 -0800 (PST)
X-Received: by 2002:a17:90b:4cca:b0:3b9:732a:576f with SMTP id
 98e67ed59e1d1-3b98f67934amr1587523a91.17.1797600331017; 
 Fri, 18 Dec 2026 05:25:31 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7ab763bdsm11368665b3a.56.2026.12.18.05.25.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 05:25:30 -0800 (PST)
Message-ID: <1b54aa60-2c15-4fa9-8ff3-e58cde3ddc0b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:55:26 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
 <20261218-nord-drv-dt-v7-3-4c8863a69d98@oss.qualcomm.com>
 <sashiko-outbox-277762@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-277762@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: tNWsD-vpCz9hkc1WaITiN1weGoj_vj2a
X-Proofpoint-ORIG-GUID: tNWsD-vpCz9hkc1WaITiN1weGoj_vj2a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX/yITWWJEWJ+k
 CkzEE3FQJbC/A8N7bh1EfmXKD37G2IvnX10EmFRnY2S3esCPptHww0UVa5NWhOeZfW/NlMQ5GVM
 aQvnrJQG6txGfSWa0X/LnmBuWxxuKqHXjDYcMRtEIY3TEOIZF/l4yoj8g50PstuSqU6PJYZnl8G
 sf0J63Y6xyYRJTeYoQowUvIpZQdYC7h+63QRGK4vfSlZikKhW7PWW9gQYTvtAn8pTglrQnXlkJg
 sRoSgDbbYc4NhXFuEvajZq4ImrzldyTfjSW0CgrZGyQ1MUw9oSaWvi+0OgUbcdBa0hYjEwRclcW
 BV+aA9fjS95fCpuk8JUKie9jKKSLwwAXHEnXCcHK5Cl/kDVqrQn6AIAKpcJJcUaXoEKORXDgutH
 veXRyLGjzWc2d3055YIyfWbSd7H+rjluNa8m12BvspNwqdPF8xMNJYaqFdRS0kIJieQJM8pHW2v
 +8tB/Y3L0P9qaV6V/vg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfXzq5ESmcJLE4j
 goQhfZUhHqbTgMxqruezsPCrIyUW8pWtFNDlmYl3BD/tpTDE956IhuZ0ectYxd7rE9Q6NdxamUU
 zHlK9t2FItavkj6zocq7YgVf+3FoTEU=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25344c cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wagSx8mppmel3z3lW08A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180053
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/18/2026 6:51 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: display/msm: inaccurate SM8750 DPU interface delta
>    in commit log
> --
>
> commit bce373502b4fdc78ed508e2029c78b12507c0e67
> Author: Nabige Aala <nabige.aala@oss.qualcomm.com>
>
> dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc
>
> This commit adds the qcom,nord-dpu compatible string to the SM8650 DPU
> devicetree binding.
>
>> Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
>> differences against SM8750 (v12.0):
>>   - Added additional DSPP blocks
>>   - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
>>   - Added one more DP
> [Severity: Low]
> Is the SM8750 interface comparison accurate?
>
> sm8750_intf[] in drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h
> only defines INTF_0 through INTF_3, so SM8750 does not have INTF_5 to
> remove.  Relative to SM8750, the Nord DPU catalog (nord_intf[]) adds
> INTF_4 as well as INTF_6-INTF_10, and removes only INTF_1 and INTF_2.
As per the Pakala DPU block diagram, INTF_5 is present.
>
