Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990CD606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cgd9Z6o4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8M/5kek
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06EAE10EBBC;
	Thu, 24 Dec 2026 09:55:52 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 630B610EBBC
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 09:55:40 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO93Whl1951046
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 09:55:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=; b=Cgd9Z6o4TipG2Q+u
 9/cvG9i83zsEdXjnTYiDsy138PfPtcBDO5w8aak5vQQzpmtLRzNVzfRSxFmjgCoD
 xP3TZ3BKhNOWAAQ07D0NdCFcAFKKNJDoynYmSF2/3pE74TfwEajant8GZxiw81wa
 PBydEmZM1Aenq7/COKyenMg7le8L04ccN/6U+AhoagWAB35mjqGkW7ZClbuz7XRH
 5fmBXDqAecfoXVzcvecujv1AIGVQU6pSKyGaHwcHTIkxf5+mHjpCTmrKPhN6hgFq
 FZ5QKWsXHJFWG+PtadlpJaghvg213o/0bMs4fRK5OpRPb/ojfdnlNbEynP4vYLOv
 2lB8TA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd9mrv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 09:55:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b9c4f48b8aso3409629a91.1
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 01:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798106139; x=1798710939;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
 b=T8M/5kekj5bt7BYk5D88FLfHWMX70uoavFB5/F1SJRx7jkhv7wyT729ACKO8WA5K9g
 GMjbCJWltO1y8iGe/uJ7q31Vcg8n9qQuPo41kEeugPwV7HUEiP2JbqkB3z3jzfLMdcSA
 csEAGC6SJLqMAVpXo75FLvkLRqz4snyqu2m6NQqrMUFdg8+Ccuw8QIlwYrC9LTCBea4S
 dhNdyaA6wmjFMVdCQ5qGtOW4mfyjLWhQUAAdZmmlFwVAtsGvpaG0Eri3HTkiC0qU1niS
 1YZ5wIoNyUsVSzLO4+808PtG1s0MWaGPuBLTc9sDbZGrMJN8EqIAy4sVXWG7DLXtH6AI
 nBUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798106139; x=1798710939;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
 b=eHSa6qLGHMbGG5FSatXbylIW+lUm7NIJJQqvRw4EOJZLloyr84RH2wo0QpfHZPefHz
 G9sJDVgp/3G56MqyDvy4sBbUpP6WUiLuKF9xMilaJsfMd6QMkepo44dgoaN3bTDcen7r
 8vl8ZhjuW9yHx4fRnGScupSqszPFIUbymDU7Cy3rk4/OxImcK2/vdKmyZSGocYy/4u0H
 ISDNE5c4511jH7AcK/yogceWNFv0AtHjTIPxQIX/DuNqt9hPd38TFV4rTeEEqUn24FTO
 Spsz6s1C6YFOyxvGazfRlojT42YN57ZKOz2oOpkDJ7JZkvMqqvJbi1dYmj/mBdPLhzHf
 Z7dw==
X-Forwarded-Encrypted: i=1;
 AL+hErEXF10Agqh59mOOAKW53oOihB+0nnQdyMQZ6lqy7LjUzgwklqTo2RwhGzPtbr3R0HVQfTy4SW8qtGY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGEMBfXD0gTh26mQqK26aU3Qy7Kt4hfsY9GnUHTGE2Lk8wDP11o
 LAH4J9GjHhNX8VhbY0g4stobxHdWk9lekFnmwxVAitRWnUpVobS4j/sX1M1zy6exUslw4uJIM4x
 nZe0hjDagoUzX1GxUHk2pKc5OPuHgSi3f6aP4RxBwNkR9QXue9XwUgNrO5dVCy74hT2D9cfg=
X-Gm-Gg: AZFdTZdoIhQxYXvjL0unVYWG5yAEO/GckUHPYrQpCAiga7Q28lrr64fFFBMJjXr5d1L
 Qvr5tFmO3a61zN9mBDzXDcEbhqSad1D+CMly9WUEMpk9PUuxH44kI9395M9AoXnz21waHdXtFQW
 zUXGjTXbrf70p8pD2Qjr7ESZzSO/Q7kgmcT8hpyO6JZpqvckUSdPtFZQH2HYDrgWAv1X2PI878L
 OrbSzzQWd/mIqKmLw4VqVcoYqxmwTfI+e6rJvyBy8LoUP6YQXWg+2TOUVYfDgbs5P+VrwxAuir5
 KAiKnOzIIneBYDiTu6dzkVCtLLDGYYr3goiRHUA2d3nqPlV3tDPcxki1T+/VHlFLNWpeHlk3n+O
 TUPypiKUFpwuo5d8eCHYujWkHDAP1rVwDvpAnDYYuMoi8KMFjWoC7TVyN9PmAqWO+p99PkDYRsg
 15ZNgHRFknGSF6ywU9rG8=
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id
 98e67ed59e1d1-3bbbb7dc4e1mr8283413a91.49.1798106138718; 
 Thu, 24 Dec 2026 01:55:38 -0800 (PST)
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id
 98e67ed59e1d1-3bbbb7dc4e1mr8283376a91.49.1798106138235; 
 Thu, 24 Dec 2026 01:55:38 -0800 (PST)
Received: from [10.91.115.204] ([202.46.23.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bbbae813c7sm14026658a91.8.2026.12.24.01.55.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 01:55:37 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <81899516-cf68-4afb-a813-1521a767ba8e@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:25:24 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 03/25] dt-bindings: display: msm: Add Qualcomm DCP
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jean-Philippe Brucker <jpb@kernel.org>,
 Sumit Semwal <sumits@kernel.org>, =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-3-cc623f1deaa0@oss.qualcomm.com>
 <20261224-tidy-meteoric-perch-7bfecd@quoll>
Content-Language: en-US
In-Reply-To: <20261224-tidy-meteoric-perch-7bfecd@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: nYPuAS6yROZAYv3m3w_ggTt8h2tV-Jt4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX4AEXopv4eHCT
 vZuT14az8B6OaqfPxvxIELoXO+POJnZZK2Ry2Tm9jwZU9ye7c2SkSu0rboTjIFzqoOYfEIMnqmI
 aulUj7vfIaJa7xKb92VNJuRvaaknE4l2twPoNB/GHkhL8NLktov78A/eKXCT9CLRDH9jtJK1TDK
 RsjZ4ABP6gCNuZQ5sQGLAjI7KLaeJ6u/XRsTtcESZ4Q9krQSVzLC3xjnDq5+wtrthQRfS4Bx0IM
 5SoeO+Sm+gq93K4uDmRF2xzU2Q44UIGvIgQ0wwk1dG92CLTkQUnvgIe16ZymmWNyMdCWZ9gh3tN
 PCLYENJHNh4wqn5FtB+56GqlM70DA0HBoRaj3a0IdaK5ckOYfVu4G9gZEG432WoqMUDkZX1SYPM
 z8YctWPNO2dJoyRc10cIXAezESpi2S5jVWwQH08cIqJ4a4Jsu2fNxIj+fQkwB5nqEFx8O86uy2P
 toVBLWD9u6ovAgAxSeg==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2cec1b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=ifDcVXwDOcBMfMFkqWMA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX/SpXL+R05xgL
 ltwWjwbKFWLxYIbHUhh4/Q1F+wzttriAkqc+PjtyvsRlOvMs0mT8L1sFGpy2jCkFuJ8bTGMr+90
 sqv/O+KqL71fUzEuh72BWMDzgdpOOsU=
X-Proofpoint-GUID: nYPuAS6yROZAYv3m3w_ggTt8h2tV-Jt4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240039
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


On 24-12-2026 14:39, Krzysztof Kozlowski wrote:
> On Thu, Dec 24, 2026 at 11:27:03AM +0530, Jayant Shekhar wrote:
>> +maintainers:
>> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>> +
>> +description: |
>> +  The Qualcomm Display Co-Processor (DCP) is a firmware-controlled display
>> +  subsystem. Its host interface consists of a VirtIO-MMIO device and an IPCC
>> +  channel used for power notifications. The VirtIO-MMIO device is described
>> +  as a child in the DCP address space and references the DCP power domain.
>> +
>> +properties:
>> +  compatible:
>> +    const: qcom,dcp-power
>> +
>> +  '#power-domain-cells':
>> +    const: 0
> Drop, not a power domain provider.
>

I may not have explained the purpose of this node clearly.

|qcom,dcp-power| is intentionally registered as a generic PM domain 
provider. The driver initializes a |generic_pm_domain| and registers it 
using |of_genpd_add_provider_simple()|. Its |power_on| callback sends an 
IPCC notification and waits for firmware acknowledgement.

The VirtIO-MMIO child references this power domain to ensure the 
notification is completed before accessing its registers. Since 
|#power-domain-cells = <0>| defines the provider's zero-cell specifier, 
I believe it should remain in both the binding and DT.

I'll update the binding description to make this clearer.


>> +
>> +  '#address-cells':
>> +    const: 2
>> +
>> +  '#size-cells':
>> +    const: 2
>> +
>> +  ranges: true
>> +
>> +  mboxes:
>> +    maxItems: 1
>> +
>> +  mbox-names:
>> +    const: dcp-power-tx
> Drop
>
>> +
>> +  interrupts-extended:
>  From where did you take such code?
>
>> +    maxItems: 1
>> +    description: IPCC interrupt used for power-notification acknowledgements.
>> +
>> +  interrupt-names:
>> +    const: dcp-power-rx
> Drop
>
>> +
>> +patternProperties:
>> +  '^virtio@[0-9a-f]+$':
> Best regards,
> Krzysztof
