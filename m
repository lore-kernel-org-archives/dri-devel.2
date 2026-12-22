Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07D6606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A+4JoxN0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DzvYCE4A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4071110FB41;
	Tue, 22 Dec 2026 14:53:37 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D63D910E350
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:53:25 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMELSrh1773799
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:53:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=IJ+TNmiYT8YvAdQWZJXADRu8
 RsAed/jdJLwfG/HL9iE=; b=A+4JoxN0O9WqPCh5Moupqt6mGRcFchwQXJreyrZW
 9SOo6DMq9vtY7vXyYrAGbylMyN7RrxWExoC1ZDU6b8G9gesUS7i03MJZ7ZNrPZoW
 7meC6CpnVQQAMNWCNzVBDgFDg/b8ukgwTeFYs7LaI0ZHr/AUvKnsUZnNjZMAWJ6H
 JedxHmksdspa41MLTS+/JVKkHscAa0N1WNVk3OcCDY6+js/2C0Y8PbHIly3g6VRd
 4bJliJUyk5yC7JITWNhx95M0/0QcS/BpRWGG3JmDFcN6FJ3bAQqb/5qoQXBg9yen
 klfHIdLUfMCzpTVwT4YVvYQvBn19mMyv7BB98+d7qWjL9Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqr593-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:53:25 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94d50bd21f9so158284785a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797951204; x=1798556004;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
 b=DzvYCE4AqAUsJyKMlzSd75KKGsecWasRwMJ/Bf+3DCSXd0se/a9WoOE0VoIBzcrfFe
 tqo+UUDOqwZoi8wxaPdXleyPQqM9lhuSuewgdJcLfu23rdW8LhCQz/eymMXBHbF8pGio
 WAN5os1l5+H4glVgwhBgCaLEG+a2qKSMs3ssiEkndD6YgiFT9+yQa6NCgOpFX+78WNkQ
 2+fZGlp3Vi2/CHzBeawx9Pm6QShmfINEM+HTuYUN2svY+zx81vct6DxW1wTwwyplIlLg
 gmwbpWFf5ZIjqiGSymzh+I2d1gb1OCMQ8qa9aFfNzrQki2NClRQ+VTLqWFeb/f80o3Uh
 veTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797951204; x=1798556004;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
 b=V4ATKAYLHIwpFxdxf1f0b1q3mCKw5X+oJ6XnnfmaY1Oufalh7+vrr/BZ4hTgblQyTu
 TleiGrtyZk3LkooWB+KO20SvV8Va/vXpouMzw44njEJ83cL/OG+DShHPP20rUDE8qQo1
 dqDz+WvMUy8anYaJ95i/XydhMRVyEixH9eqyXquJmaLx04s9VWQqVDW7Oeb/Lrti6rhE
 ZDvztwVTQTCVNWSWqgMnvLHXt8X0VqjFrHDROhV7yv+Q0crmAr5PRLNH1tVMczbJy0Ny
 mYseeg7ZVDSlsTy5qfItz34zPt7Y0ZRhHSESW90ZqT5qN7L+sJwSZwVfISTu0PxsV554
 O0yQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFnY3aYj0YYsC3KONWwG2jme1BjVBDR9NhoPU4o4gHO/eM00zpiTMDf96xzjUUbD4yzSJYDuYYyu58=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHi+kKIkE0OMvXnEi7Ob9YlpJU5QPuXYf1ZzrcU9QNKrvUBEfpS
 0D2ywRt9dEsElrgOXeJEJAKxOlrFFtb65Kf0FOe+O3FfSqrzIzYJZFCIk6g91xsUEY9UsLZbRwk
 WcBq5RCDTWsjiGuUtqIFPV11bKMzKIgTseZ7WgLaB7kKimz6t/Gl+Jp8ovc5ndDEKDfvkkFU=
X-Gm-Gg: AZFdTZdQcBljBuJpSMpxmO8tBvQvCuFF5MDDBiTKmg+xVQ/mzBO9ElyrEBd0EXQcBB8
 jFpwkWgCR01j9mMVpBz7+e322C3PzDUPOZ9cDIRAx+v6J6i+MujVusRfLSSAoSF1b4g8t1xS82r
 DpR7ITuoNEIHuNKt3mHa6+4BqEBhZnaIeGynid9e13RyT/InBKuIjz763LGEcXvTFW9J1AbAaRl
 cA02LZOi35KLSF9V/dYAQzNGbBXh5Z+C8e5136a7ehMr8CW3dibSgZ0A1GeRei5QaBdAtrOHJSl
 zTVHaE0nsgtB7So6lW2JQfv0iojoYDaWqOzGhuZVqqMP9xuRFF5lJk9h2WXUJaOc/tuAbm8mVaM
 5gYUGwUWVe1tFkhaNNaykMVaUV1YsPXhGMMI2dkrzpbmNrokKqey+qQOCNAXlg6sJBZ1/6kpasm
 e/amRb3Oev2vT3eLA0VOqjn+7aV8WbKApkHxndxvldE2r7dPYJpBC7bNk1hZeDdvZuLKqPLcRv
X-Received: by 2002:a05:620a:4506:b0:952:a916:a06f with SMTP id
 af79cd13be357-9562c00417amr396874785a.22.1797951204351; 
 Tue, 22 Dec 2026 06:53:24 -0800 (PST)
X-Received: by 2002:a05:620a:4506:b0:952:a916:a06f with SMTP id
 af79cd13be357-9562c00417amr396867385a.22.1797951203846; 
 Tue, 22 Dec 2026 06:53:23 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c591da08d2sm1241272e87.19.2026.12.22.06.53.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:53:22 -0800 (PST)
Date: Tue, 22 Dec 2026 16:53:20 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 Pixelworks PX8618 bridge
Message-ID: <q7y4qzjnmtl5eopwskgzhrlwfvumr2igw3pmcyi3s247eu5qt5@6zwix2rxd5lx>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
X-Proofpoint-GUID: OZLb6YuzHBmEFI_tV85_AfbWJ2kznw2m
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2a8ee5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=09Yf6ZCghIuzbm9d4P8A:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: OZLb6YuzHBmEFI_tV85_AfbWJ2kznw2m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX5vhQXnWH2Q7A
 frX0QGCZ3n6h7oGHVSPD8ILgc0wHmi9Ne/+ZDmdfOoxUfvYDOs/yBYYZpiEKxkYlR0bk2PHeDi3
 DHaHj8WmVLGrMI1cvwz84acoYkpGo8g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfXxvfW31jeztHN
 olh4xFifFVNI7Ln2uGzVuAceDrc+91miBCmJcgn1KnIkwgJ4JVU2T42PAjJ8RKbccVuhDaowzZq
 aWL4VP4ljc+iha2q1cXUSOxctavjbdqvnUZXoGJZiMAmxMdhl2OZGc4+wognsirq4H9QIODPnyk
 RZkoeRYEvB/VbWqHDM7QPfyb0/ulSoT9AhH1dPkCF5uX9snJq5HFtV0/FeXW3d6SBr1lEL8WLC4
 OpssNXgR09Q3mR0KsbTwou9lcmkrU06I7ruLYrxrkhQbWRP6NrXdeRoI44TkZ4JouJLk1BLE0QC
 K96sZKXAhZ0D7U/yHuOYsCMz668ZqGqtfLrRyzj3ORC64EhMRcvwGRS2f+gTKptS8witIlg6qIA
 TGPFwCA+x5Y5rJrQ8DNE2/wDDTKHX0g2hDP2Vi8c/1Q/kwa0yEvaFagv7gsS38dnTk5aIykrHyC
 poOmazv8aI5XVXYikNg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220043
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

On Tue, Dec 22, 2026 at 03:32:21PM +0100, Luca Weiss wrote:
> Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
> and hook up the Pixelworks PX8618 bridge, which sits between the SoC
> and the display panel.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 104 +++++++++++++++++++++-
>  1 file changed, 101 insertions(+), 3 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
