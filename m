Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7939F606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FM67ic86;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XrzvXKot
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CEF1410E0B4;
	Tue, 15 Dec 2026 15:03:33 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 213F310E0B4
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:03:23 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1FFX2602921
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:03:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 fwuKgRp/UmUI+OievHRa3tGid3O9ZiTPGNh6kw5dB5U=; b=FM67ic86SOa5eZ+g
 rVrTXAc0jXPB3jVMsweTxWSF98xK9vDwxze6s0e69eQtt7bTIJZO6+EgytjQLAwL
 eyE9O8EeGPbA9tBt6P4b4dIRDxjL0erQp2LBZTIWeLCnxlGHuv6fG4s1h0t+U5Y7
 CloehuwG9KHvAs74iTzOXnBSrxlvpOIGxgQyX9LDgLewUbs8zuqXSd7wkGXHbHLf
 T1rLxePmpqD2GN74CCWQ4xX4nNDEEdg0tspcne4sYkbcwAaixzVxZkTVCHa7eDjv
 YC/fVDe0hnfXMMEHyYWR04vAVw6KZQ5yDgUuDVRehwT0NzRiE2vXIIhLH8tCTLP/
 i01NeQ==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com
 [209.85.161.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma25ms-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:03:21 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id
 006d021491bc7-71e0241d335so11054eaf.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797347001; x=1797951801;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fwuKgRp/UmUI+OievHRa3tGid3O9ZiTPGNh6kw5dB5U=;
 b=XrzvXKotHE7n7xgWk7S+FE2oWmmhuJktIJQApNTJVKSQhwUIwP1chaL/vCTu5gyT3x
 lYrhl8tnm0PWItJUcQVLZGamy6ApZ+BY9qvwrU5CmQk6X7dpDgUHyc95Yt49qMhVXjSZ
 IjLVKI/OWbBZUz5EwTmYPHFOjknE3gZMQ4+mcczWASEol0xEA1ieI3kJu/GVb+4OPgWq
 EedVw2mdRuNfJwpXyNu3JBCgFuCMsmjOTwcPQh8IA/xCDGnHPZSM+XZ82j6c9r5HRi1r
 3YrqHHm2beUOb0eqwQjP58DT+MRRmspJ5A+o2ppSv9hj9AWNHpDhwqlm/dl1bBJMDyqv
 1/Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797347001; x=1797951801;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fwuKgRp/UmUI+OievHRa3tGid3O9ZiTPGNh6kw5dB5U=;
 b=2rJ8QfeN5PXGAcqA38EwjV8HJ1crrel7CAKmzAomBEHtBMJnAZTal3PedkOwQt97Wk
 QjB47pTYUQQKzAZooL4k5Gx91KgwPicZsL/Adi/+MdtlNrPKLwkqnKIQJBcW7Wep1Wtu
 yZNjAS/UWkI6i8yZqI4GHlIN+RizvA5eSf8btosMdhzVg6V1NRKer6KKgAwpY0/og553
 aspd2VwXJ1+klCHt+m1aVsTUp8w01POUgsTFMXqIUYvcvbo1Lv0wj9w2dVdl+03UthWq
 J+tYYeOTNhLJyVsCkJBTWtyzX4oTL0bDolbAf6BL6/FKU4kp5+6LABuF+PXsgh3g7TaP
 IfDw==
X-Forwarded-Encrypted: i=1;
 AL+hErGObpI0+ZvI5jJDxm3krx2djZkCdebPpK3soClqAE6Yro0MiLUvgjLhLuz4yyVEPaUaxGfOckhP4ro=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHCwlns1nVDDv5d5zET+j+pLYpGp7YXGURxRlBUWCqUg/zIUO5R
 nJZOzYS961+4I9Ag93vRpgU5nBa1xYiGsUoWhRl9y9G93wUOhWq/qYF1Xz/8tF07oaW89YgHlIu
 8vK3xIZXINsYPinxASAl3SyKoYvoT3N9vC9DUP6ENs7iUAxn4TEasEkIqLDooNpJzL7OZre0=
X-Gm-Gg: AZFdTZduj+TtrLYldSYfyFV6t8UgdDmLHL3wbYW1XSCFGRnPNCrS37bjnKAYywlWQ7e
 vtosp07gAzVYPdfAkE3osWKvkUm9rpA925htJGxYAeDmsAjzFYAW+eXBZVuK0L6OWIhzWlKIu8H
 GV9GrfqqVBjR5x9Bx6kHMnmpMvdDSbV/xAt37HDMS+K29VdstZv5lli5dBSe6WKRnoW1Mi+901H
 6tNGZsPR7Doh2UpgFPhmCucKuhGdn3vhqd6mreqljcEFnVrvJJuyzI90dVSC6NMcZEpvOTS6SMT
 N2JDDrWJDomV1YNP6obsGB5YykNZx1nhsC0L04Qin9GkBGGBQxhfUhWnr6e8WUbcGRs0iTUmqY/
 /v9DJJjD9GyG8KvVfZqCEhDfEx8fp2pID4JYNeiSeTPGVp1U4ib7w8bLGjTp4EuFhniwXQ4k=
X-Received: by 2002:a05:6820:338a:20b0:71d:bb09:6578 with SMTP id
 006d021491bc7-71dfa16084amr1900213eaf.2.1797347001172; 
 Tue, 15 Dec 2026 07:03:21 -0800 (PST)
X-Received: by 2002:a05:6820:338a:20b0:71d:bb09:6578 with SMTP id
 006d021491bc7-71dfa16084amr1900154eaf.2.1797347000480; 
 Tue, 15 Dec 2026 07:03:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56577f9080sm70888466b.16.2026.12.15.07.03.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 07:03:19 -0800 (PST)
Message-ID: <fdf02377-b229-45a9-aa1b-8ed2f06e57f7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:03:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 06/17] drm/msm/a6xx: Rename "gmu_mx" power domain to
 "mxg"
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
 <20261215-hawi-gpu-v2-6-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-6-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX60El+AFV1Yl6
 o4JhqjAYRIYMYrxd8S7s0x1JD74/cstjL97oiBzuyudUraCnm1TWU1lKh2FHpWZEYE3Hdj9sjhp
 bSw4koSkzXbmF9e/O3pDOzSLAy1x3O4=
X-Proofpoint-GUID: nJPbDe3NHNuojHzsuRumj2VgsImUioHE
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2156b9 cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=51HODuyaohO2EVbHQWcA:9 a=QEXdDO2ut3YA:10 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXyUnkMd6c4ByH
 fPatORFFWzExmh61LuArTDjDjjNr/XdJ0Tngx10QWFHvNQvx4YMezSnAfZ5nxBxvoig6PQD+9kP
 8iFMDqe8kmxs1CZSFEK6q9PLN9BAgEjvPmfCLkinqbssGv++uv1tee7NjNe/Qe+I1whVlXK5ccC
 8/uLBbvUT44zdtMn7D9tRLu4mmCgSeIEo57jM2W4Giv1EN6+b7JNSt2ey1/0nhk9FnquspcCjzJ
 WktEVs2CI/TN2c7u27ydnqqTcjC7oT6ymsH31CkqEqhayfXqfEhn2wnGKOt7sm24FN56/5p5voG
 HcOR5iGP3FKizgpa+TLrN8fuYCU0vsbx3rAgbucSN7wiH/2RNq2KWdvswlo9WLx95hUJXIZCfun
 MV/UPj4zwAOwtxsEOBH/FXk66DRDJAlyX6LnmU/yw1WJ6gLQMf9PaQwwcSWPKaXZ8mSDm0Iq5Kt
 p7GyrP/N0bDgq1BqiQg==
X-Proofpoint-ORIG-GUID: nJPbDe3NHNuojHzsuRumj2VgsImUioHE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> DT bindings for Hawi/Maili is now updated to rename "gmu_mx" power domain
> to "mxg". Follow the same on the driver side and also update related
> variables to match it.
> 
> While we are at it, add DL_FLAG_STATELESS to mxg_link like cx_link.

No, the commit title is "rename", so this must be separate.

Konrad
