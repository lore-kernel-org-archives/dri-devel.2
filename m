Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5EA606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K8XXg3FM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PKjkj9Me
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC14D10E784;
	Tue, 15 Dec 2026 11:48:09 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF9B210FD4E
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:47:58 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF7cuiO3917746
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:47:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=IXhHB7F9hdaW9a2JUpwc5NUa
 VQ9S+uopSAL/kaWu8fE=; b=K8XXg3FM4fE1ia4Ak0n2nggeF7bwXsxQny0cCWiB
 EwOflH3YiK9hTGANEQrztfsG7qRTxD3gqAB1Kv7xlhlExQk7eF83qwL0vt0Zm3Pi
 pgAx/Io//aYrQ37OkiBlR29yZzEXcPbyhzbe8biGD5861CBccFwgSfJtNpnBQHw8
 S4RSpUjAzDPki5+mWfoOvgN5yJduAI4dEZt6t4i53AVEzNWf3w5hEvwTONS4ddW0
 q/0uki9pyaAW/cXk/XgrEQ3ATDjvYxzZs2kJP2YQcKzeSRcNO4+Ahq0JpVZZU6lk
 9MdE1tkU7JB6Ki0Fmlu8mUU8pICDJowM0BO7U77inmcVxA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgs59d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:47:57 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-53639e47be2so9495381cf.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797335277; x=1797940077;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IXhHB7F9hdaW9a2JUpwc5NUaVQ9S+uopSAL/kaWu8fE=;
 b=PKjkj9MeJjHuc+jMK2pNlf56O6LNSce4SPFOgIgtn12q9CZ7ErJfZdR9wbCFpdOrg7
 CBAD1xjhKgEbVYaaPxLSz4vDFxKpXqzLAgNEre96H+ZQgiUHF+93/yLvPt/g1j474Fl4
 iOJvizsqktk/WND7jwsmI0Mp1C4uFECM1I5asyrjDiagrvOcdUCJjlC7eu/EwIRLWnHB
 x4BqLI2j+3Vyki8vQVV+nE7woc6FHuq8lTFXygdC7tZeZUu6wfL+9VEa+sDF0aZHLv/R
 6LdUy+Zei53BpMI6gnxCd3TxwSjFK4wp0/NZkWAe6XZIirgIkDqe7WmpAXnC28/CANs7
 /q9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797335277; x=1797940077;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IXhHB7F9hdaW9a2JUpwc5NUaVQ9S+uopSAL/kaWu8fE=;
 b=TkIILxsjXBU0XYD9FyB0xq/HOQFq1aiXDfgCOwWWA6l1rhz/3/LbGf2bDDnOj1ZwKZ
 gKQMkDXYETzjGmpsm40zNKVSez6Wv+O6ve9fG6IDCpkdWWV39BLd+VobXwL6+xxS++RF
 VhGB9j2ffxqXL57LwfOd1bEpEQ3l9KVoU2QZPfSWHlUE7Ss4Quy+jesDHfG2UChHfcpd
 KMkDrgrIkOe2HD2iZH6lrKHxm7XZwgB/eMVO6ikLndh4MFcBIYbmBa4zglrTQ3msikFI
 3sPj0GXrXCfL9JypIX9kKwLYbDGhViTaNO9C9sJeRh89GSxgv1kLZPGWBP+KvKcrmg5Y
 S44w==
X-Forwarded-Encrypted: i=1;
 AL+hErFkjdDHHLrh7uSqyj/WXEBgdHjRMJZmhPfIEUYQxThaQZ5uhCv8mtl8U+yinTXynubw2JiKGveLWfM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGPcTpfJ2kjkxmRH+tdVfyLn3J/OQCjIPTkLwkJcJ/BXaJ6yIXZ
 QZ0r+vTsyEyqBEBGcNatH3mGIvP7HTuCczOPU0Ud8ql/WneSWl3p264qvSx3yib+2b4FU02wlQt
 5DNV7O4AeRasuPzbfsREIAN0UVdP9gDAJgID0msE4YUySZH0L7dR66omMYFuFuTN8dgIcNFg=
X-Gm-Gg: AZFdTZd4xvQ7ATOW0byoXjUz6FgRKb0BUoK+HcMun4C6WPAXHNm5rd9Y9z8Fy8oIs4m
 8InK7UaUb1rmW+inroW8Sbz7rKcWXWlH8tOLRZkQBNW72DdgQ/Vwx15MCn2N9qIlfVO7IIQCK4w
 x4+nNaGh5tWeOqWH2BVpycN2PMwsl2IDGzd5txH1rVFPKhrmNO9L2y9WsGabCiVTXilesb/tJlH
 REzmSCMmX6WxuCIOnW4qcz5coy5yFbteEkxGOegs+OCNSibdpXXC3a//nCadfMPc/BUZrQRFkWo
 CKuI2vkngNV7sZYOpDjDakin73jjvgYlBI4lX0cPN4G5NS72jM04JMnCOvDjyZXnLir5PLmYwSm
 +9Dqk29+GOo/e874RuF/KRcgejvcxEAPwGHJntItlG4Ui3b6K32QEo5XyM7NR6nMUCHSzjggv/A
 ==
X-Received: by 2002:ac8:5e13:0:b0:55d:32ed:38be with SMTP id
 d75a77b69052e-55eab5aab78mr167612461cf.56.1797335277025; 
 Tue, 15 Dec 2026 03:47:57 -0800 (PST)
X-Received: by 2002:ac8:5e13:0:b0:55d:32ed:38be with SMTP id
 d75a77b69052e-55eab5aab78mr167612141cf.56.1797335276434; 
 Tue, 15 Dec 2026 03:47:56 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e8f5807sm3330996f8f.22.2026.12.15.03.47.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 03:47:55 -0800 (PST)
Date: Tue, 15 Dec 2026 13:47:53 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: glymur-crd: Enable HDMI output
 via PS195
Message-ID: <dyhar67m7zriasguncxqk7bkye6so4tksqryzhbuve6snyslhf@effujdhz4ggg>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
 <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
X-Proofpoint-GUID: eZNBAGUT6zmU-OQ6bxfRJ2fsn0zSPIMl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX+rppC0WAFdY3
 raQRl7bE619ICU9gcGitfJ1P3VJ3jgbSl7nNHeT7ZxpkOwHlDeB61GYcF8897vclvlI9Llx1fx/
 iNBY8OvY0KE2DWZ4iEns2UbNbh2zoms=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2128ed cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=PNVNQbLzPbY7xtuZYiAA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX4yGtmfWiYuCP
 Cv4M2qXHYnQar4reMZZe1tVK5pITBxe0PvkV3ZnE6GnlMQ6uwyjjqF1jA2u9SADie/aYjzwv2Ai
 UoSdyb+2tvEx2ardTdIVYMCCF8xoVOhT/HLDNlluTjrRylXu7OsVuPn9eIAysmdJgO8r8qc/W7k
 A2rxGlFTnUDK3dCkrwtvx6n5pUup7LTFoYHkmXgdnkVGUpqOwPjbGn/Xo9buj5eZXxwoH0KjVBs
 NM9nAxcBb1JgG+GWciiFuhWKqZbMsf4mAZYML4hWQH3b99pyWKau2lkyYmZd/l34Z5xkMDNzPM0
 0NPCWMMZhK4fqyr0YqPdOT5dMFOI/cMUkq7nNOMlsNsGmTdXfU2MaQ/ytVnPJ0TbxlRlUoLUOxv
 W4Fed2M+lr7TsnGRHqZMTMeHDsepG6nyfXqWdQG161teDhc6yRpnij7pkqO+uNzn2sf8zS02b/x
 SrG4EFV7PgkpFXH8WGQ==
X-Proofpoint-ORIG-GUID: eZNBAGUT6zmU-OQ6bxfRJ2fsn0zSPIMl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150046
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-15 12:42:46, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Enable HDMI output on Glymur CoB/SiP, Mahua and Kalambo CRDs through
> their shared glymur-crd.dtsi.
> 
> Describe the PS195 on i2c13 (qup1_se5, GPIO52=SDA GPIO53=SCL). The
> PS195 GPIO11 is pulled high on this board, selecting I2C slave address
> 0x48. Add the three HDMI power supplies with their regulator-enable
> GPIOs and pinctrl states.
> 
> Connect the four-lane DP2 path through the USB2 QMP combo PHY to the
> PS195 DisplayPort input, and wire the PS195 HDMI output to the HDMI
> connector. Add the GPIO126 HPD pinctrl state to glymur.dtsi.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
