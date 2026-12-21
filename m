Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E15C606A334
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fqpyb4Sp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ehgarEPR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FE8710F648;
	Mon, 21 Dec 2026 13:52:37 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD07D10F64E
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:52:26 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBVN7W3248015
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:52:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 yZE/Ksx9XzM3wwseACDtSQsEeboiUl4jk/Tc8+CxL7A=; b=Fqpyb4Sp91PfQFW3
 seBU0Q4Enkh84r95wopEILx53VsoRPzHuuTNX7sMpl0c7xif3DNQWIvEU1ZF0nPS
 t5Hyru+XRkse5fQCWQh6FD0JK9rP6fVpoSXWg3S5FI6iiHvASVmg3kJSIveZ+H3R
 A3zDzYfaZ2KfgI07nJG0Rb5fmlNKnaqNWVa87Ga2aMEpnIy4ilFZkp72L/6qrK8s
 LOYKYQeQzZ9xJOF+qQ20wDkE9JF/TgmmSKY3B0Tze+mHb7PRziQzQ9pVRXTqzFWF
 dkM8leeTvze0tKLDmAde1tOAe6dJulPGe/mRLuAFWlWB3CPhdDLi5Ru8MijnxRsN
 i8bQ1Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy189egw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:52:26 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9531089004bso31976685a.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797861145; x=1798465945;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yZE/Ksx9XzM3wwseACDtSQsEeboiUl4jk/Tc8+CxL7A=;
 b=ehgarEPRIe58V+xLwNjYRmYJ1HmbZD97lRgHh6c09s0P1mJPxbFWxQfc9qOV5DoG14
 Lxdqt1/JHTHyZYm6w8kEKZGmzbJPh28uG4Gep7tJxxdFsLU+1u3JpGe/998mtn5o5E7a
 dKQVQfYZVq9ZSjnr6qyPSzyGTABVbs5FC/mrtwG7ObYJfOdinyFI/vurOgeC3sKe8Tin
 XyFe75BWQydAkxfKv8YkWmbbSmebUS+ZUfaJ2uWz/3NCuRg7RLKsOjvXsWcMjLsqfMv1
 d9iuSNCY1rm/+td6/L36ESmQLFz12W94JjSCtZf3yArFDUvPXSn+AcLNsWl+qfGpVrWo
 ts5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861145; x=1798465945;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yZE/Ksx9XzM3wwseACDtSQsEeboiUl4jk/Tc8+CxL7A=;
 b=D2KzirWXiVdIKtV7i9lZ/ZFSUTICs7wg4GKw56Rr91dtdDzi8m5930qGwiL9PyWfn7
 +ebx8aNi3uM2jktr4qI0gXv2XtlwblwratICKGAJOK6D2gD5KFcn9m7FSC/l/kPTZw8u
 4fR2ukU86VHLAPVTsKwJn7S56B4xEzTXBp+2V9R8VMwsN4+PAwkbDyUoWEDQv9ykGOdO
 0se6UDGiqU+59oT3wXQLUC6EphDe+bDNGjCABWLqUbIa2b7ek7D1cjbAupAqQZN5Fn25
 Bs/fkVAktirn2w5xaoDV2f4WExDAjE3zvTInwP0Cg8SLZJrC0r1fauytKzfVE48grrEU
 V5Dg==
X-Forwarded-Encrypted: i=1;
 AL+hErGgEVmeG/dhOzQ0AiRGbU6PhlsM9Q2nVdT0oAd5jQ9sCoZjfzmcwR0AT0+LMtmE1QTMleKRhwBgMYQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEV2W+dA76R90dzgd+gWsW1elYdlIgY2RFvO3n3wwmoG8CNq3eM
 6AfFJoSgs2gpJ2Cg6veZknzxJ9RUDaBFDa1DZiTmVye6cRs1aarJ/fkztNwvVQLYAxkMGV5PCLP
 0BPFwIOJs1rN3l7VrQOO+Nyu3tE2cRLuIauWS7t7ftrq+O1xut0cenQxZzxmMi6mQ83ANZ1E=
X-Gm-Gg: AZFdTZcChTjUc/7VNSMsgXgNHts3OrmuCm+ouxp5Ocdx5wu3dwFgWFytnLqgfyAwuyg
 VF1zigWCztiVKrp4gtn5EG1hxYVtUqcgAE0dy8ZYN3X1Imbh0LETpuWjhhzTfIhTwun1sY5lyvc
 70gQfnNnl8osVL1oCum4eG0G97QZ5ON3cfBTQJr+sUaEDbaK+4ubigxA/50I59fgKOfZfQ/E9wx
 9i52hw2iFiDy0s5sBEPoiZmFAO3YuwEKRqeiE2bx4mH8CmiVWUd+wYrVufCWhQrcRq1BGDPiYBs
 ahB4xowlnUcta+55SpoRLXBeYPrAFcXRAikyN/j115HofowBlYAT8XbjX9/GAgxLMFHaV8Hnlg2
 xD3aiEw1jZ36+akSU34bDMV5ZYCz0vKhgTP19/0FUh0LgTNE73vl/1ybj7yCqSSTIA6fOQAslf4
 Sm5j9SURJ+5qB/uU41oSM3L6xWIlM8LBziIWFfv4HgNotk1Qt89Pq5gheSWPGZ5Mvj2N7EJzyS
X-Received: by 2002:a05:620a:2a05:b0:949:f8bf:b6e9 with SMTP id
 af79cd13be357-955a225818emr681985a.25.1797861143631; 
 Mon, 21 Dec 2026 05:52:23 -0800 (PST)
X-Received: by 2002:a05:620a:2a05:b0:949:f8bf:b6e9 with SMTP id
 af79cd13be357-955a225818emr641285a.25.1797861138719; 
 Mon, 21 Dec 2026 05:52:18 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57ea1a85bsm1446561e87.72.2026.12.21.05.52.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 05:52:17 -0800 (PST)
Date: Mon, 21 Dec 2026 15:52:15 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/6] drm/msm/dpu: rework layer mixer allocation and
 mode limits
Message-ID: <kbkhvvgmaruqouskodznwu64nyxhavwx3wjjfakpzglujotrn7@bkhh2uwjgm5k>
References: <20261008-lm_fixes_final-v4-0-fa986071c3c1@oss.qualcomm.com>
 <396781e8-8115-4524-87a8-ec989330ce4f@oss.qualcomm.com>
 <a768dfee-fcd9-4c67-892b-19c4f73817ad@oss.qualcomm.com>
 <m72q4tni424tkaxn53jqlhoq4kjgb5pwfpn575pkgpsm5v3kek@xvbktg2xca22>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <m72q4tni424tkaxn53jqlhoq4kjgb5pwfpn575pkgpsm5v3kek@xvbktg2xca22>
X-Proofpoint-GUID: AiCyvViVC3zWOWeUZ8DS3PSJua1TV2cq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX4F5Cbsb13c1h
 WBnCEaJmWMbBwbOpEjoiCdOxchoVZzuSRgzIqDNUivJiTXJxGa60vM3V5U515fmweG9PCRo6q9h
 kU14pGFVy8ucQldWeJsJCXaZ89vezKY=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b292f1a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=eXM-KH-EJ40_54MY0-cA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: AiCyvViVC3zWOWeUZ8DS3PSJua1TV2cq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX8BZk/VKhGIAH
 Ffo7ynSzkfb/7Iz+v/5aaSoTnIC+bikx8QKOdJb0Lvglb+ww1WBPBnkHC3NoUmBOc1K+3akUl/K
 ankuT85XhPkxuUZ008UiQBXTVEhyyD+b/VGpQuRhWjBGgvbN9xqsfHs03/z+yJ6JS5H1z1rF3Ek
 Ku77FqEwP51LyJ46dkPYVwmprjga4StTbgS/ZXpBVdYcIF24jSD8P0ADvK8qqdCcs6mWD11EbUA
 hBlql3/6g7Sn1Fg1mTUVdVTV2osKQ1phJvG6gDDh3/qqFLH08TKwgY+0rVwakS8ZuI/I6EbzwS7
 Vr405pgXTJmgU5Jx9i/7LZtFSEkGO+1MTamZjHK25jfnABB5EJVLDbK+HKxwhLoWvb0plHRA1Ho
 CQIexuHnGfWWLUdVn6FJVp25jyVr9TC2mH+KJN85/qrcU1x7ooR+C6JLjVsFuCjeJXXxB/qlfk0
 vi8DovnVr9X2GG135nQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 03:49:39PM +0200, Dmitry Baryshkov wrote:
> On Mon, Dec 21, 2026 at 05:35:33PM +0530, Jayant Shekhar wrote:
> > 
> > On 11-10-2026 01:22, Mahadevan P wrote:
> > > On 10/8/2026 10:53 PM, Mahadevan P wrote:
> > > 
> > > > Currently, the DPU driver bases LM reservation off of the maximum
> > > > supported width for the layer mixer and an arbitrary MAX_HDISPLAY_SPLIT.
> > > > However, these limits are not hardware limits meaning that a single LM
> > > > can support higher resolutions.
> > > > 
> > > > Switch to basing LM reservation off of PINGPONG and DSC encoder hardware
> > > > limits.
> > > > 
> > > > This revision also adds clock-based mixer selection and a source-pipe
> > > > width guard for mixers without source split.
> > > Hi Dmitry,
> > > 
> > > I missed the ongoing quad-pipe changes (https://lore.kernel.org/all/20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com/#t)
> > > when preparing this v4.
> > > I’ll rework my changes on top of your series, check the topology
> > > interactions, and resend an updated version.
> > > 
> > > Thanks, Mahadevan
> > > > 
> > 
> > Hi Mahadevan, Dmitry,
> > 
> > I think the LM refactor series should go in first, since it removes
> > max_mixer_width.
> >  The quad-pipe series currently uses max_mixer_width to calculate num_mixers
> > and num_dsc. That logic should be updated on top of the LM refactor series,
> > with the topology interactions checked.
> 
> I'm fine either way, but for this series I haven't seen an explanation,
> why v3 caused a regression for Xilin Wu and if it's fixed in this
> iteration.

And I was wrong, the explanation was there, I just forgot it. Sorry
about it.

Anyway, this series still had other valid review comments which should
be addressed first.

-- 
With best wishes
Dmitry
