Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6B0606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cR7ZzYnY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LkEbZP0+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56F5010FDA6;
	Tue, 15 Dec 2026 11:07:22 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EA4010FD9D
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:06:43 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF8ocvr3215756
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:06:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 QxgwU2FiaI55xMGjeE17+mRBnKf0+tQIDM5IVUxfL6Y=; b=cR7ZzYnYTKDbC4ZP
 sfCk8S8t39kthjYqGNzr4fl3uOjtj7+S22sVDCLeBLfJKPSlvqMPu4pV6wkjkeNm
 tiajTav5tuie9+5y/s7P3e9X+Oz5LjNbPFkI/Ze1hKchBDLb9mSC+04fApHqFgy/
 d0TnbtUu87wAZuQhD/Pucl0EmQGqeIVJBahPYgwMcpF3G4L67cgEOQTnNvHhK+jg
 HGrD//n4WwqlUskEughrDZdqncT7CfalN9HM7GN1/Lyn/U5LYf7PnYBGzi45WTU1
 mIbDpa+odF8gtKxx+m9f3oPR3c/XEl4hd9Qvt81PKe+5ClOaeqkIykYtS8+5/W24
 NognNw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gty4a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:06:42 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-99f15942731so11412241.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797332801; x=1797937601;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=QxgwU2FiaI55xMGjeE17+mRBnKf0+tQIDM5IVUxfL6Y=;
 b=LkEbZP0+oR/5H+E7rSsG7gtlyBTLe8rlJmpkyMLvveFjZfAZ7LGysGqRXqNAi5VUJq
 dFIVAX7rbgmQmoQK2wke6E39K1bGHJPu8/o1nN7ZFJQhT7P82lOcz6tMY/tzozkHfBWN
 54k5S2+s3vUjSKuO552NubZIlsc7UE+8Co88FfPJBKQxcxdFexC863q6JnNcis1HY5sx
 fZ/NkBp8K8hJsdeYjZMhUsDOGtGl7prq48x+wAUGaBRiiKXbG71eCIQuzXsN5kAxeyO0
 R/F/w4cUgqOCYveiI4yEj9evHhqP3HcIpU85xACN4zWt4ddw6ggDk+i0InyqFauDPFf9
 gKJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797332801; x=1797937601;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QxgwU2FiaI55xMGjeE17+mRBnKf0+tQIDM5IVUxfL6Y=;
 b=mJNiMlz5rxyn13p7EjQzocaI+iUuWmMbEpZi7uiohWqcoPswLDlzC8en92mZLSmcVw
 eR5+HvvjN6bJisbutuYUvRigvU/AQanxJ9YYRhRqDNRZqpr7jaAt6C4uKMXWyO3F7IUi
 wJhaeJVa4rkAbPI+OOt4lr0/tBIVuaai0+bbriAqB7e5tOdwWkpQLtRg5/XVyYVgj3vf
 gEjyUd4oX49ZW/IL8mxp5oyg6K7Qc6XhV5U+7huiqqN4SkZpTZ1NUV2+FxhgiPHRQA0F
 NeQ2IPOmnelLwtCXLvHEhUVdrWicmB2KJYjNB4s+QTbh5kn7U8hCS41oB+Poi9UqmyeP
 6eOA==
X-Forwarded-Encrypted: i=1;
 AL+hErH0cXpjuvcrebgjAk3+BEqbVcG7jX3zE6KpwIrAI5+ctANowCeMgXgLGXx45ezeta1eBIdGBtYkm3c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFymQOvJ+8GxmrLad2puoPddW20dT2HLvyCKy8DBPASfLp7pf4B
 FADs6i0wJmT78rZWJaCwXjgs3njFtbxhZ5ub/v2OuxTfu9rSUQiSiRhb6VH6igAj1ibqlNFqGml
 9hlKFa+sy2rNbnG9Fbe4Ppa4DhuAoxeNfO8vWmihM8XLfakUbua5SR8IdS8sgYRIEDRauk2o=
X-Gm-Gg: AZFdTZdKBikxNyTCWUDB1bPbHMaDTk69v3Qi6NigijbT3pzqjcT1z9zfAuVHT0ccYBj
 SN1/I8SsitQ+3LYBGmPEtM/HEuXY6os56Adv68CsL11LDKYN7B2ZnKsznURfcaYjiFR/bwqPA2v
 ZV5W1I2AG3hQ47aPBUatAOGngOf3uSzdLfYhk5boDAa7hw2TQuQLjkSTcSyVlQ3h8OequOwM/p2
 A6tXGr0njkYY8nST6cy1JfIclpZLUz6RfDzEuq3pnUm6C6ymyT55t4Tv6dUW55Oki8M3hiZ/gdj
 LP0sNUKqkx7uP8FaMNXw0Tc+mb0eR7rw3MYZCv1oC7EUGB383InNCCHp9Tp5pXqr94t5kWSq2B1
 FEWng4vN6VvFrVEmFX4KPpXoOqbfx87xpj3QXvFCm3Sqn0kFQCuSH8yRwQG2EkoiYKU3zb/Y=
X-Received: by 2002:a05:6122:d24:b0:5f0:394c:1d59 with SMTP id
 71dfb90a1353d-5f1a17b3b70mr712278e0c.5.1797332801520; 
 Tue, 15 Dec 2026 03:06:41 -0800 (PST)
X-Received: by 2002:a05:6122:d24:b0:5f0:394c:1d59 with SMTP id
 71dfb90a1353d-5f1a17b3b70mr712258e0c.5.1797332801014; 
 Tue, 15 Dec 2026 03:06:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5657892532sm46768066b.49.2026.12.15.03.06.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 03:06:40 -0800 (PST)
Message-ID: <0efd9e47-2573-4d3b-a8a6-d111eeddab53@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:06:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
To: Roman Linev <admin@mswin.me>, andersson@kernel.org, konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 lumag@kernel.org, jonathan@marek.ca, freedreno@lists.freedesktop.org,
 robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch
References: <20261213102549.870390-1-admin@mswin.me>
 <20261213102549.870390-3-admin@mswin.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213102549.870390-3-admin@mswin.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX0lWaJDVItKcO
 n0K4DRHTKdO9WlZ+6HCTtVLpsXX4QzDCHWRfutZ6lOHPpGyX7oyAPEy+cwoZr6adpxGg1PZ3Fyw
 ww7c6NHHLnfHPmDwOAZZtuwdqW3kL8A=
X-Proofpoint-ORIG-GUID: 7hsfPSaZhk6VwpM_HT1-pZVafUbWA9JL
X-Proofpoint-GUID: 7hsfPSaZhk6VwpM_HT1-pZVafUbWA9JL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX82+pNA1hNKiG
 CGLwEvd0Wmdsr7+1SavTljg98D1HfUGjTec+iZszD4cYHI9rNxH07+hkX5fv7AHEdVpQnR1darq
 69nZCxEm5ldNQ+XhiwNt5v0JfQYClhxNaf2E1gCkivXqr7lnXdwFqyr9HrhULKBPfjjrsS+bqar
 ZupXnS+9TGMU1Sw9WCDfkjxAJQuLAbVvlbbhpcmviVhxb2Fjt1vDix1Qb/FubpOLK6WaSCR4Srk
 VWDY167sc0wwD//a5BZhyumI7U3UeR7DzgUpiJQLkg80rr7TWesrIK6CtXA1w/Qf/+9EF49BVKx
 57FB+tyakD3pZfWrzNhoAx0nfl/8zerUOXmCIBECwdqsvkH91iiLzWeS19QQCsBfnlzVyXrtyz0
 DbLdFTKSY7d46xMCapyyYIk0cbraCAgkdq3pSSbFaBwNLcFRCVHgFAQhmD3h+lIXfKi0Mlox+hg
 DNOQFtfDOxO8NJUXOZw==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b211f42 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=ib7fw8dQ3y1x-VwMORYA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150044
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

On 12/13/26 11:25 AM, Roman Linev wrote:
> The SC8180X DSI PHYs at 0xae94400 and 0xae96400 are described as
> qcom,dsi-phy-7nm. This selects the v4.1 configuration in the MSM DSI
> PHY driver. The downstream SDMshrike description identifies both
> blocks at these addresses as v4.0.
> 
> On the Huawei MateBook E Go LTE (gaokun2), both DSI hosts bound and
> the CRTC was active, but the panel displayed noise. Selecting the
> existing SM8150 v4.0 configuration for both PHYs restored readable
> 1600x2560 scanout at 60 Hz. A probe-time PLL lock warning remained.
> 
> Use the v4.0 compatible on both instances. Leave enablement, supplies
> and the panel description to the board.
> 
> The visual comparison used an out-of-tree board DT on v7.4-rc3.
> A follow-up RAM boot used this patch unchanged on linux-qclaptops
> b46f2b89ca3d with both board PHY overrides removed. Both PHY nodes
> matched the patched Qualcomm tree byte for byte. The live DT showed
> qcom,dsi-phy-7nm-8150 on both PHYs and DRM reported DSI-1 connected
> and enabled at 1600x2560, 60 Hz. The second run did not independently
> verify the image on the panel.
> 
> An OpenAI coding assistant compared the sources, prepared this patch
> and message, and ran the automated follow-up test.

Please rewrite the commit message, starting with imperatively
stating that the DSI PHY version on SC8180X is v4.0 and then
follow from there.

Move the AI notice under the --- line so it doesn't get pulled
into the git log

Konrad
