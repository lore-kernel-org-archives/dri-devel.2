Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056C7606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 11:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LbqYhZw6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMYt0x51
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C2AF10E957;
	Sun,  6 Dec 2026 11:21:12 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0721410E946
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 11:21:01 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B6AMPvk254748
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 11:21:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=+YZeQAC0NVNWovddawwewapL
 46k2aw2LR+W71iNWLTg=; b=LbqYhZw6WEGSxbWC55/DTZGTSfCjGWHJwtdw4vFH
 s6zpI+WxXJSYajI8jVt72ljvkO0jereusqTPuBoPy4+byATMv56w/JHVbCF/b7E6
 6dSM3hhin0WgbmAawmVKYlKf+Xb8pHJybU6xe6ivzHt1S/hcRElHJLoa2tttiOzb
 FW9bN3NEtJjumShe4ZF9b3UQmQTxXTL7VsBLq4hFxq+jiAyp+6EPfyzVN4zShxj5
 jzrqgAtuaRNT+FxssdCllv6OLn3naoNEI3Fprm0XFPw6mMpZCLKDVrGKdQ1vyjkL
 A8XAOD2Hi5NLwQB8snziI/T9w2yFcFlPi12qO+sDhCRzww==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk53cq5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 11:21:00 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94975041698so808194485a.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 03:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796556059; x=1797160859;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+YZeQAC0NVNWovddawwewapL46k2aw2LR+W71iNWLTg=;
 b=JMYt0x51UsZD+eVvSU56OPNjSbCAw7ZvA4NLeeR1hbeLGTsN25sWj+dTCRFyPyN0cA
 Vd8w6qF0a20Gts7NON/DwKgvkEIdNcjSgCFCph+9B+BROAAA5KVzICb/INAWTOIdyxZ8
 8ZBBPj/HSi39TdOnnusUb3LUhuOa3uSFLQluacBRdFFGVCNz0aYHd0BdYzURVALHI/lR
 Tiv1J4EQSDgLT1as89X0dUUFhqyQQDwIstOFm4aZrnKGh2INoIsQqwmwx6YpYBCqQqUJ
 g57NVCbGk79djavjRjUbV6gWggGYuSzJoFiKJbHUF95YqN5U5ewW25dNy5KSmtTojKin
 QRYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796556059; x=1797160859;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+YZeQAC0NVNWovddawwewapL46k2aw2LR+W71iNWLTg=;
 b=DtDg8CbHLUKj46AjIFozrxw6big0N6EYq8s5i7Rgg1uRA5rmJ6KiB0aVbgOTdEKt44
 fRbx/g/E9QWq3u5zrS7hmX/NmgnalNFsmV9lvDP1PlJmyHDVNpx/NV+kZz/6iYr7+Me5
 bwEZEdq3Z4RIvRCTq5cISvY48uvaFqlohWLdNxmCSyq05dRQfdW3C198NLll0esiMpUN
 4uH5xFJimfMS1mNMLpcMARg9ECPx4s5JSgmUDb7+DcgnhrXtvBnXAuaGnVgsnTBVXFgJ
 BbVFVp2Eb8K+VN7T+GiYp0E/ue9zAcJDBwpE52JB6LkptN/KAX5U7RZRt28PAiMJvznm
 xQ2g==
X-Forwarded-Encrypted: i=1;
 AL+hErGkOr3YCXFzEdD+qAajDgNCylNHAfoGmnBKz83aLMVEHRK9yNv1KGg31u+XPPYZY7pYEnr0adKKgM4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/WplvxzwPQnAC2r7Y+l+PNxbWxZMHsLz0K4jRVZcrYoN7tAN4K
 bhqNRrBIaZRKp4MJNPxp1MSOhngXNJ5/VTs3efZqQG/x7IjQXhFfisYL5MYEOwX13nB5CMfeRLR
 1JJvLZvRSKFYNEXncMLeidAUJBm/GKYsAy60BTfmtwYSOTGsZG/iATe3vDeqan8JAIz/XpTY=
X-Gm-Gg: AZFdTZdOe8ZYYW68/boSx2lN89koaERmAy1+2+2h7mUihRtUhRcHjWftvbfR5gsz1Zm
 ZGLGVfaA6ntBZJzTMDPB0t+OaXoyYFLvlCnlTK7g8Zj8WwbI6nNRaE1Edrf5RIvaBLQk1DZqnj0
 w0y62GQXnhSJsKioVPhePbMA+ujQCkeSUM6mhE6qmb6jfp6AT7MVoSwnoVjHDY5qTh5q0ZNvIs9
 g7F+dx0Iy/xBPfIIt+HYAdUeUE7l8LVTY3jOm/O7RVY0Uv10f1bwvY1688GmIYqzIWrvikdUXMP
 tHtTdK2hIPZOfrX3eN7KP0sLYtDuk56VzyPX51in880f1n+5xwuwpUPA+sND+XpafPjZQF/4Y1V
 wS0gyCPdaEM0JVNJBKJoyD/+Vc32Dj3dvHc+vzu9kFR8tE5BGc1n743VyFkGYgVj2kbm3VysEAk
 Xf6hBQ8vF3lVMmY8ll84zgu/G7CtBKTQ2m23SMt7PP3VDF3r5Snxe5BR63waxQ
X-Received: by 2002:a05:620a:261d:b0:949:7058:dbcb with SMTP id
 af79cd13be357-94a7228f934mr1674794485a.14.1796556059598; 
 Sun, 06 Dec 2026 03:20:59 -0800 (PST)
X-Received: by 2002:a05:620a:261d:b0:949:7058:dbcb with SMTP id
 af79cd13be357-94a7228f934mr1674792785a.14.1796556059134; 
 Sun, 06 Dec 2026 03:20:59 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b0037deb88sm26877741fa.36.2026.12.06.03.20.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 03:20:56 -0800 (PST)
Date: Sun, 6 Dec 2026 13:20:55 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Burke Cates <burke.cates@gmail.com>
Cc: robin.clark@oss.qualcomm.com, Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Message-ID: <5q53k4tfz6c3mk5sn3yx4euv6eprp42olmv4cnwgw3n4v2dnke@toqmayttlpke>
References: <20261104072048.3486286-1-burke.cates@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261104072048.3486286-1-burke.cates@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNiBTYWx0ZWRfXzCFBOi3MFEHr
 zCSD4/0dheyon9ducFZx1Ly4RuXQ2h629b2VFj+0YXE9Czq9l1nNmRMHChAl2jbo6eqVHSrudNm
 RxDWJBQ+o4LqU9LACwd3qolaJatY2AU=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b15451c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=xoDiPwRwF060LkpGa4EA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: P1N5p7O1BsYxVrLTDxAlRXYMjFRYyTKA
X-Proofpoint-ORIG-GUID: P1N5p7O1BsYxVrLTDxAlRXYMjFRYyTKA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNiBTYWx0ZWRfX13VfIO5P6o4u
 BdAeuFMhKCcgY8gqQnINNTFqgCDqnMlEu3sK7a/Tr9St31RmRPBvTjRcxQmCFRiOMTtXN2Baw9B
 T48pIszf2eHy6twKXjh3XDIiJ51mvsXtCuxUJWThZvM8P0mPVZgmV+ax85NPQGVzGjfitGETbrW
 zthA7k/zZxnqZt6ZeoFp3a6bGxDgckIp4u/ksnI1skwE0SNxwASSgqgSduTEL/rDNFJMjk26KIi
 nWxxogQ27XRp31qMFZnXSxdoY0omFXMrD90PGgFgxNWCk+1eourUWBX3rE8+cUht41/8y1a7zjX
 4kMsYmofxkidu/qgMhJ+2wvPpNmZdPrJEbaJnYGdAmzkYBuMkaPh357w8/dxc8iuZAwwVrFJ1lg
 b5QdUcRJBAVLfSn9C7PWzzARIaeQv/ol5Ykh5FB5liBnNUVQUY5XgASoLosNdI4fpoyF/qnqWo2
 vxhMfbgURVxBtB9WqDA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060036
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

On Tue, Nov 03, 2026 at 11:20:48PM -0800, Burke Cates wrote:
> Commit 1bda647ce61b ("drm/msm/dp: move link-level teardown from
> display_disable to display_unprepare") moved msm_dp_ctrl_off_link() and
> the PHY exit into msm_dp_display_unprepare(). Unlike
> msm_dp_display_disable(), that function does not check power_on.
> 
> When link training fails, msm_dp_ctrl_on_link() has already turned the
> link clocks and the PHY off, and .atomic_enable() returns with power_on
> still false. The next disable now runs msm_dp_ctrl_off_link() anyway,
> which writes REG_DP_MAINLINK_CTRL and pulses DP_SW_RESET with the link
> clocks off. On an ASUS Zenbook A16 (Glymur, eDP) the SoC then resets.
> 
> Skip the link teardown when power_on is false, as before that commit,
> but still drop the runtime PM reference.
> 
> Tested on the A16 by forcing link training to fail and then blanking
> the display: the SoC reset 2/2 times without this patch and 0/3 with
> it.
> 
> Fixes: 1bda647ce61b ("drm/msm/dp: move link-level teardown from display_disable to display_unprepare")
> Signed-off-by: Burke Cates <burke.cates@gmail.com>
> ---

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
