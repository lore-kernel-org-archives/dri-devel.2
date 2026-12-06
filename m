Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1D6606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 10:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NN6c9pOL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a/Cup3VL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEE2C10E1D7;
	Sun,  6 Dec 2026 10:02:04 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F17410E1B4
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 10:01:53 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B66aNrQ1476029
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 10:01:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 RThqxUzUPo8TQ6IMAasq3AQzXbkMqS0WqDihwZlbofI=; b=NN6c9pOLMQEQ3uJ1
 fzTEtwvzX+NkXY8yX4QnwneVWirODmJ/0iL5QCJpMREz7hR/S/R9OrQosTmFAjnh
 9rNfq0BC5Xayhzbwjz9BtIBfC9XEOlhCMi5WgprJ7VhYhZIeoQIZcCO6kd9xn747
 xoB2BDLj13z+APVYruG5/qx+MCZbZd+25J6oGoL8YrjotzD36vPZX8NK6mAhsOi3
 JMkMc7hIMTIdH97VZs0NRhwSIpjAewyKCX1Ne1zgZoZVTnCgWsmNucqVjg8+3bF2
 m09xqOBVhyy/uQ0pdeWPgC7mzXC7uGaSkpIyY1N2Xy9t8I21gg4RmxeIeYOWpnce
 njsFSA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr379u-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 10:01:51 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55d7544d113so49533161cf.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 02:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796551311; x=1797156111;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RThqxUzUPo8TQ6IMAasq3AQzXbkMqS0WqDihwZlbofI=;
 b=a/Cup3VLIrzIu5yw5h31hFI9VkbNcQL5wpmKJHV7T2jGVuewXDgnJxwfzHbAD3f5wg
 5nS+DD8bCxIbk2ivSxqodOBqnWmFQSwnENuBOiWZl1izo88fD9mB8evi39CcLjdqwTxd
 /2B76iGKXqrDeWyavctpsLZ4W/X8RWH0z7jH6GWimp5oTHHWDBgrJqm9hNDnFUPgHOWg
 PtNEBFMikLytqnid3JeSzK4+Lv3Dx57+qXdXzipUnW0B1anx43P4jT/1N9Ld5q9Q9Gjf
 204CcDK8EDqu9vEPPig5bmHaJRuar1VTGkD1bLb9XIt0vlhjJFpFUZ7ISOeDeE6KwIDE
 Gulg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796551311; x=1797156111;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RThqxUzUPo8TQ6IMAasq3AQzXbkMqS0WqDihwZlbofI=;
 b=cBgX+ryq3Koh9MMx+RM0PwFxojubhFAPXiwH0YHJDNvhzhRJWWFGXichIX79y8g7HK
 j4ddOrABhY2tnZJ21PY8WM7cnlo5dC5zzhKGlVI6EFTv3+L1ZUd3y93lpkTnptYM0kEJ
 abLUFlFaw1CVo0Cri16BZcU544YHJh9t1JUndyF6al6tG1giLE8tyJ9yEU2qBHnzRz0S
 qJMdyYoNrGpHfgc7vXoQwd8y8X3nRBCQZ/6VEu55RU5GyHXexu53afbkjoGRurWMa5P3
 MPQqLXdcOFo2dmJEn3Fq+szbTvmccTZcNjTE3oWmDlYiylYiHp66KupD17p3VmOJsfHS
 VXew==
X-Forwarded-Encrypted: i=1;
 AL+hErG3NkY+ZqhmeEwiyvr/rfwySvqYcg2fURmD8oJK4Pse/rnE8bTevGPYAwUIUy5b/YOQqBTrARHbPEA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8uahcH6TNPyPKeR4f+vcWphQj2i9I8L8cnSEn3aZmvT2WLNur9
 8c+CxwHpHqOqwPhH5hnzumtkK8+sVJGHWeCMtY8++PG+vdFoMtsqmExrhG8LPIA0aGAwlKj68qz
 WuiZQPeVqI+BkCukIDSXQzmmbjh6sUHh+wnDL/RALUxB9DGOyqLqmZJhQj3DyHGL77m3LMEw=
X-Gm-Gg: AZFdTZcCW4AMNEXQjVkZOutQpaDnUVt3K/Nw22hWz8OOl3sx6OpB6LlzCb7i+XWQ82E
 6AJxEQJNMhiF/8zDHZtEbrbmfBsBKNo5y7of//pYEfr4Vw3PRseesAXpS6RQNVOc4onPv/+Cx2a
 qTt9amnniJZFji+hcYB3/8wAVFprOCf9lDUezscAZ1KWEunlMW7WsEF3n4GXAg3Ta5wTt4gQ4LA
 NLycU+7oU0VHQjF3EF5LqNmroY/ns20GQj6TFCIOVxonmazRgIxxNbZPA/uefIvSAnYB522+t1N
 iWTn7ZLY2HNGUVPm/ALW+l+crwfcMZ0uRLt9qBZKxRqVN4PNcUqbRXPZWqtXtkpoZC1NISColAz
 x2kO+F9pjxSu8exIWlNyIciUnIeb/sPPMN6Kfw74sZI9XrL2K+cOrlnW0WztRJr697u6Q6TviOX
 8j53a3Sl2BAoR00+KUwUcC46TOUZvPwQ+UnTFfnKtLSqub/spYz958RMUHVqdy
X-Received: by 2002:ac8:5d48:0:b0:55c:c77c:ab18 with SMTP id
 d75a77b69052e-55e38da25b3mr106109221cf.75.1796551311197; 
 Sun, 06 Dec 2026 02:01:51 -0800 (PST)
X-Received: by 2002:ac8:5d48:0:b0:55c:c77c:ab18 with SMTP id
 d75a77b69052e-55e38da25b3mr106108911cf.75.1796551310797; 
 Sun, 06 Dec 2026 02:01:50 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b00376fcb5sm28075281fa.12.2026.12.06.02.01.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 02:01:48 -0800 (PST)
Date: Sun, 6 Dec 2026 12:01:45 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm/dp: read eDP sink caps from .atomic_pre_enable()
Message-ID: <nxk6oopota45gysslqsiiefhu4ji33zuw2v3ch6z66ivdzs5kz@2andrefovqbr>
References: <20261205-msm-dp-edp-hpd-pre-enable-v1-1-deb11e490e62@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261205-msm-dp-edp-hpd-pre-enable-v1-1-deb11e490e62@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: UjIbeLxt1Nva7J8_nuq95mswZ7o3dpvY
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b153290 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Irlo1BN0KXoymyYopvMA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXxqgIg2WfWh+2
 eK4LnNcwCU1QSV+zRCZwg6DHQeZMDLHopQRfVB7jNitr67VXLWCpJyOyjSOulOi4O6XBKPA45+f
 IVN2kt/ompHOdKBgPy5pclSj0fNHh+VJ5B4hN36YtJccSRHFFOw+BxYXcd11pb5CwLPMJq8JKDR
 klm799W1EXr4266P8TcRBN2RJ1EOy1lpCKu/IjEiyvc17qCMNprfeJrKLfu8S+nW2goFU2P+d5J
 s27Xi2FFXdid1moWByB4mogajge++4vGN2eXMsiKJ7R54JCONQUAtVpZUMxxkZLRpZxacy3gvdk
 cbohmkSj0NSZop0SXVPP4KixxE8jYbvdbBBzA/Iv3JKJWgDqSikegYZiegPZJ+vL+3FnYUaLgnz
 hoDyEufY9Ma/PDV6nuDb/+8YnOTy6Q7eVl2ycfO6U0nwdBRkzM8dFgu1E2ieqS+aRktcOTfMTka
 yqFkoOcC0HCQi4E8IyA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX14h9XWyZ6P5I
 D6WJKw8mXDvmPStQEufEffgnjc9j/lu4CsGg887sTuPyo5Vj2Cl5ez+LKrxnOhexHY+avZo5SqP
 Rtbfz6YOdvcFRrO+dS8VNM+n65SHdU4=
X-Proofpoint-GUID: UjIbeLxt1Nva7J8_nuq95mswZ7o3dpvY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033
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

On Sat, Dec 05, 2026 at 12:11:03AM +0100, Loïc Minier wrote:
> eDP has no HPD-driven plug event, so msm_dp_hpd_plug_handle() -- which
> reads the sink's DPCD and fills in panel->link_info -- is called from
> the bridge enable path instead. Since commit cd07d6358840 ("drm/msm/dp:
> drop deprecated .mode_set() and use .atomic_pre_enable") the mode is
> programmed from .atomic_pre_enable(), but the eDP plug handling was left
> in .atomic_enable(), which runs afterwards.
> 
> On the first enable of an eDP panel, link_info is therefore still zeroed
> when msm_dp_panel_get_supported_bpp() derives the maximum bpp the link
> can carry from it. No bpp fits in a zero link rate, so it falls back to
> the minimum of 18bpp, and the panel is driven at 6bpc, with visible
> banding and washed-out colours. It stays that way until a later
> disable/enable cycle, such as a suspend/resume, reprograms the mode with
> link_info populated.
> 
> Move the eDP plug handling to .atomic_pre_enable(), ahead of programming
> the mode. The downstream panel bridge's .atomic_pre_enable() has already
> powered up the panel at that point, so the DPCD can be read. The
> matching unplug handling already lives in .atomic_post_disable().
> 
> When exiting PSR, the eDP .atomic_enable() skips the full enable
> sequence, as .atomic_post_disable() skipped the full disable sequence
> (including the unplug handling) when entering it. Add an eDP
> .atomic_pre_enable() that skips it as well, to keep the plug and unplug
> calls balanced; this also avoids reprogramming the mode, which can't
> have changed.
> 
> External DP is unaffected: msm_dp_hpd_plug_handle() runs from the HPD
> path there, well before the first modeset.
> 
> Tested on hamoa (Lenovo ThinkPad T14s Gen 6) and glymur (Qualcomm Glymur
> CRD), which on first boot see their eDP bpp go from 18 to 24 and 30
> respectively.
> 
> Fixes: cd07d6358840 ("drm/msm/dp: drop deprecated .mode_set() and use .atomic_pre_enable")
> Suggested-by: Dmitry Baryshkov <lumag@kernel.org>
> Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
