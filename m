Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08125606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dwOORGVS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bl9ms2JZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6633110FFBC;
	Tue, 15 Dec 2026 15:00:25 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C360B10FFDA
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:00:10 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1WAb866883
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 deud6xrYGOZjB4kN/aj8xTu4r+mHzGdLkhJvDdrZMc8=; b=dwOORGVSb3IXij6g
 eHSXoShHJQPzWs+pCqy2UjXelNcX63NgrvOhxTlQUKb/Al7cWgGQGZmkcyFz7Oqq
 PTcR8+xHuBy0BkecB1Cfm3AbcwDhG01UUa1KrPM9MskJS+AfK5oG3WBr9J3kR3lF
 vE/R/z4DndvcRJ+X8Pdk+nmaqTThJOJ2RyvqVRzKADElSxm/JFWzNPGyX01QITqm
 l7xzq5S8chwTPPSO/on7RlHoDIiKlqwXjGihKmWpN0PCrvH10Yy7FhBwhH+pyAde
 ULeatXmknhM9/EE9l+wqnd/whAbI0DwonGbCTCIe5j2ICiP3OZUcz9V8o8nG9qiz
 tQJw0A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0aefb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:00:10 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55e7c8ba388so1013611cf.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797346809; x=1797951609;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=deud6xrYGOZjB4kN/aj8xTu4r+mHzGdLkhJvDdrZMc8=;
 b=Bl9ms2JZGftirE7Hxjzjc9AA6R1UeKG8gWb8k5VDILpBV8IBAahxGCUre72wC95V6+
 P3VBGb4dwFPLX3fxSjO45hgO/6xyTvniQ8jUPR/shhdBahra+Ua9ABN+J7A8/3ZqfYgE
 n4IY5ZORt9HyiwWHfy/fXEtoyykL+zXjVLt7TKnmZMwzDU+K44Ujz9YpnsJz0DipG6Zz
 6KadTe7KdAMmHAmNmYVw6gmkrJT7b1z5adtfv/hs6DL/2TxU4z6rg/XimbxoXp1HXyDi
 GDkCUIpkKq5ju5qmD0Nj/zlMaoelZTmGivQMu1eQMYi7BZ/nwY54hybFg5Tw6eYNv4aD
 e67w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346809; x=1797951609;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=deud6xrYGOZjB4kN/aj8xTu4r+mHzGdLkhJvDdrZMc8=;
 b=lqMVfAVOHwruYbH1YUkfacA1abpmKq65GW85BkyaBfrXsRSfpxCIIgvAEbJ2Zn1zd4
 vT6TQFLR/FB2G4pGOZcYDZI+Y9tZvm70z8Epvz9CpI4ndG0bpAZazm1pKtKqf5kP4zTF
 Ps2g3fhVbEPgVg4xEI/amIXy8E1KVBHw4ew0xPE+tWU8JfyS06Apw3u1daE5eKainztf
 VR/BkHc3vr/BwRi3TCTIfbV/8Y2jc5SOCGtOz5UtUFvBNKjGj0UD9ETKadQ3vvQ5QD0c
 +mpz3ARhpjeaJPpqbz6eVR0Uhv6D5aNXqLqb6u8vPLQdnMqNk60IFe1lhZmrfuIAwOP/
 OJyA==
X-Forwarded-Encrypted: i=1;
 AL+hErGAG22gPpnGly0aVjcSIDbhbR5F/VwEbo+GuCNRdS+8uW4A071xeVcUQCOcTuPRpqXAO0Lw9bEe2Nk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGzwpbOE6LDFPuNMEbna01jbI4MXTF7jQVU9zXCeQ19STYWoT3P
 vFO9RncEiOM3TIJfd8wLSAD+5NMz2S+zYZenEuzLg18vy3ziybXjt4x+XPvK9B+XhBoP953+CKi
 I0a4mnmq+Ad2oQMmz00h5LMJNM9yh8ViCLzt9MAh7jKmpSaNnPCfojCscBi1f9zWNPb3ZxDE=
X-Gm-Gg: AZFdTZdkVkBSeQO3rj6x1BTdPeDegq5oKgZYT9kcqqYLU6D/aayBtyMG1ynMMO9bUTS
 s2NMt0lB3ZmbPEfDc3vT0cyxZ0GLVHUOUrKSZJ+V4G6kWd4mi9/msr6faNPlExwt1EET11atn0R
 Fzzwtkx9MEu61fQjoQsSFar0nh8ASc6txR8BAJrsm3WgCU3uLgZcqCULBFN7Vtk6kJUtHohAaMm
 JamTc/m8Z+abbE3qigpCgzGiYdLJGZ1jAAyEDOnHdHNYl7Yh1ooggJfuMSpVm6JPeHDWRz89xKh
 ooOkgPh/MiY74HJxYacimA/XARXqaPORzRQiI40wYH5esiowMNDw435p7X4UYqazlTMjQLeNiKA
 aKHI0dz/sExfuy+k8t0Of0WRboNnV0PyUFjWDS1RDNKkjBObdmxKt98pejARzsJe+YP01+1E=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id
 d75a77b69052e-55e9fd0e90bmr240267691cf.4.1797346808879; 
 Tue, 15 Dec 2026 07:00:08 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id
 d75a77b69052e-55e9fd0e90bmr240266021cf.4.1797346808054; 
 Tue, 15 Dec 2026 07:00:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8064d77c4sm756132a12.30.2026.12.15.07.00.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 07:00:07 -0800 (PST)
Message-ID: <bf747ea2-a53e-43ec-95bb-a0fe7791fdc6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:00:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 05/17] drm/msm/a6xx: Clarify RPMH dependency vote
 variable names
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Taniya Das <taniya.das@oss.qualcomm.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-5-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-5-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX5XYquc55lL9d
 C4mj7tNXEtn4MuJqhrhcGxA3H07L/xn4MFHdUN0u7Hqmw7OEvrPDDsABc/0jvoN/GdAsk3Eki+p
 e8aWgHBrM3IUk2o1S1JRbIdMgX82EaTwhPAXXJj3Htv4GiQoGYDN54UmS+3QsS72prEqyojyXH7
 rRhca4fpQKfRdvv+RjA5AxFJN/9a7YLTcORPjWj8rcznVMhpTByN5cY9eS0BFVDpLOl9EIHoLYf
 Fj4VU/s7CmOB6M+YB30ehB6LMRDE8uptX39Ivy1DoMDllvB0vJM8rXaED/kvLwQyfCyKHVddRcu
 yQjKrM2ZYowmmA6XulOiPPPL8r04Ib5n5muFEIR9PsHnyLyx4Tfk/sFRwj23Hlw5Lh99IpXW2QD
 Gft/NnDEmBSCOqiWjYNd9vkAGnRC3EkaksxuW4zF9uO7y3zdMxE0x0Lm2DBUKFpA2QHq+BZbwhS
 WdmvKioGMwUHo78j5mg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2155fa cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=HSqLHJRYVueDq9Qs-28A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXw/YhuKhwdOVp
 wndHO0Kr6Heqo9ckBrFr/phqDq3sC1blnB8Iziz/N4wTd+A7jkGZEvvbJJ8eDB4wcjrbgVxv7N5
 Lt/+ZTSRsfe207h8y/+ZfEwwB704jxw=
X-Proofpoint-ORIG-GUID: OtWl9WgzkYlsgoLxrqBu7UfDjTSuMSD5
X-Proofpoint-GUID: OtWl9WgzkYlsgoLxrqBu7UfDjTSuMSD5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> Use mx_count, mx_index, gx_index and bx_index to make each rail's table
> entry count and corner index explicit when building dependency votes.
> This makes the complex dependency vote logic easier to follow.
> 
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
