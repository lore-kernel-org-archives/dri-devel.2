Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790A1606A329
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5irYASb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=As6Qgc2b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C568710F142;
	Sat, 12 Dec 2026 23:18:28 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88E6B10F134
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:57 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCLamLJ1318842
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 VWtswO3hh+UKFbFGIAdIFS6A5z2noPENpek1rbN0u68=; b=R5irYASbM3l1pw3h
 R+FSFJNq9MSL/dyU7LM57Bbmi84ESOD99MEFO+jSkum9sdcd/FBcraCcsjqwkJS6
 4ZZv2re3fTTQNOmncKs4uO4wbVm7QrFEwYf6axECb0q6YQCKETDMxFd9ay5T0AG6
 poQbYq4S7tmT8quQNQBKiykuZa4zlde67aCuAyaL+g9ChaUZqHrAEz+Q7sJqY3dK
 +htYBr21KssO4tvTynEpwgi527YxmlB14kIu1r+DJHVY8jwL/5SHepjjTDIS9kI3
 WuhjEk4XHIySQMtEC+C2SBisSDCQr+1lzwdDi/8sX/T/G9e3+G7qaCAeQTWFrjdq
 08DjJw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv9mb1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:56 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55c5cbc838aso58116781cf.3
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:17:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117476; x=1797722276;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VWtswO3hh+UKFbFGIAdIFS6A5z2noPENpek1rbN0u68=;
 b=As6Qgc2bNNzamMuXP4YCwAwQ3G1fRbZLItMwX9ewMBNcGSdaDaapu1JmOlsh3C+mnt
 x5auJceqreWJ2SR2VH6b1fGSJ786xRg8ftobe2J9uduDaOodxLtJ/35Jy45RUE6n1S3n
 Bxf85/OH3qPP7Q6FN9XE/Q1Jsq9IQInMPWbazfynZZd0m9HBNVMevFK2Ytl+TIoTqAQF
 v5ifi1fZ7ljlM1Ys9AWNK4q82OXEuuCVXvBh2LESWYvaPxJARHQ1aRFETOE6x4fIU50y
 9TVwt3knpn3ay7NbquGKRiAAQJ8NKG3KTquuzaxGO1A2/b76g+ZACQKApUN6znAezSfJ
 lhdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117476; x=1797722276;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VWtswO3hh+UKFbFGIAdIFS6A5z2noPENpek1rbN0u68=;
 b=Nl2Q8ZMWJDuY3DBsqHB3XtmeR6QK2j+DUYV+jr4CCdrPVMjSmCdC6DkvOLwwog/7hK
 80K7jzGd4mB3NQ2Ah6mHRJIYBYu9rfKrSTa8Tt0byDofi49FjwRkFALS7NydX0CDehZa
 Q7sHzlCggTxvf3L/k5A6AYupQ8b6ilxtPuptiCd/CB1FCKy13+CsSui1QNplHsIPQyAb
 s9mRYqUnOTTB9ZHJwee0tbaJ3e5k+5GPBfIUFfeFE0GnlPh39RFzmUFwln4Cg0kOxVwL
 R/WJpXgxHIJmxTe1nH/gXE3wZktdNzM/0Rp4DR3/hltQvxsCjrzSy3GiqcrjggtkR3v8
 Tylg==
X-Forwarded-Encrypted: i=1;
 AL+hErGyHoGSU/GqymCnJ2XwaJ9hpN9guF+OUD0cJo8CHSzWr7tP+otphuefFcIHnXkLdXZLX0Z1V0FpTeY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9WCk/yIguRy6RlahhcvM+tWlT7OS5TJQtQ8ttpkC3IymBfDT+q
 nu63HnE91lrJT11pOMRnu5ArWUgpQlUbqslTMT5oKIf7/sbDSjrEusSV3oc3nR9aOTOPHLThAV8
 itCPucSxogHrp1mPpBA9YIhgTV059zcGnvV2GNUqSDCJ6pYNTu3IDs9i3Upw9vg/XN+tgHUk=
X-Gm-Gg: AZFdTZf/1uhIM+gCqmoTm27mupMSH6AxrklAzIw3noTJ1YgTb3T2ZOZgNv1Y2n1zHEt
 vpa6i6A3qBdGVwijbN6q4MRC5doy2jq3kZITeEuR43t+gz2qQCOsQMTUq+P7hwJmPAZWOh+JBoQ
 dt43nit6we0mNwaIITwJDGAY2hY4+8J9rx8CgT6/N0PPNHm8ErUhc3PnAP2mIHKfwyKfgRronUR
 ssPld05XAmTb6rgpHdjzB5cEjXn84a5sMRVks3m8z2wYUOn3CYXPf7Ewa1onlEbcd01/MV+HrzW
 uGjquyqpCsuHRyEmD5NGUXWf8Ee5Uw0PGKCQzEwKoa84xVB6+ZujZC5Benqk7PFH3TMNklwXLq5
 B98Yh5xMLesTSUG75HG5Cbafph4NI5ysS2DdzRd0FdQsY+hY5ZEjK/MNzFraQqRrUdaAGWVQ6mq
 azlxGvLa5v+zqsWELYEDy0HtN9Dby+YByxbtq3+XVVeLT+AfSthoBP/n+1SyOSTg==
X-Received: by 2002:ac8:59c3:0:b0:55c:c7ab:4445 with SMTP id
 d75a77b69052e-55eab59ae2amr41712641cf.29.1797117475932; 
 Sat, 12 Dec 2026 15:17:55 -0800 (PST)
X-Received: by 2002:ac8:59c3:0:b0:55c:c7ab:4445 with SMTP id
 d75a77b69052e-55eab59ae2amr41712161cf.29.1797117475498; 
 Sat, 12 Dec 2026 15:17:55 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:17:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Jesse Casco <jesse.casco@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jim Martin <jimmartin@gmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH 0/2] drm/msm/dp: make the eDP 1.4 LINK_RATE_SET path work
Date: Sun, 13 Dec 2026 01:17:32 +0200
Message-ID: <179711279320.3092400.6333952744805607528.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261120192050.73315-1-jesse.casco@gmail.com>
References: <20261120192050.73315-1-jesse.casco@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX4ureGMdzlUeN
 0GhsZGL85vd6FMIITSDNNTT+XEDKLiPLxZn/oQ2uj8B56KfeElVrHLtupA+kPtbehTjtkbSd9SN
 vVnDnESpwZTW3DfrYhiH8nu8bdgT/SE=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1dd624 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=e5mUnYsNAAAA:8
 a=uIppsyHjneb0VMsMqn8A:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: CbodT_VwecRuhXIOju-gKQz9TtCUXn9c
X-Proofpoint-GUID: CbodT_VwecRuhXIOju-gKQz9TtCUXn9c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX4k53e8j+TLgp
 fX6Hk/QX5++S8EIftj09qLaplQIQThKV3dlAKUdTZiTRa0QhGkLZMONNPvpteOzM6jg+Lsbx8qe
 Gx/MF08BLvnmH0B1W3GRCVBnLuvJGBoyvPJ4isvOJkNWsH3/ih+hUTf/Vo2/Et0mmfrnrMVsjpU
 TcR2bw2VruJbcvcaxpPdY0IvkIYkkX5NmSvqnmfIXgI4aGRzTZi8j63FgVLLQ4KH/AtLAwFuHqE
 GzMv8AI3KWbo7DfYwcupJp5bSzSfRLEMTp5eTuaPAfPf7ZyV5E1AOnXI4ceiUjbvGLt4GEZbioY
 e9OSilo85OkMrRq/7UZ/urIgoGwyUCl2/twSYJ1KzGQsWwVaJb7QSmDQDRHjabwc4aRrHwWyH5i
 ZpCxSUSl4AHGNVPaY4j+3IE3Xdo+3EO7VUMekQMVrqnb/piDQ6mmZa/upQh/FU3yWstlgjJXa86
 y54gv4ZU0ldEIXLo+CA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 14:20:48 -0500, Jesse Casco wrote:
> The eDP 1.4 link-rate table support picks a LINK_RATE_SET index in
> dp_panel, but the selection never reaches link training: only rate and
> num_lanes are copied into link_params, so LINK_RATE_SET is never
> written and the rate-set fallback branch can't run. Patch 1 carries
> the fields through. Patch 2 fixes the fallback once it is reachable,
> so it stops at the lowest table entry instead of dropping to a standard
> rate the sink was not told about.
> 
> [...]

Applied to msm-next, thanks!

[1/2] drm/msm/dp: carry the eDP rate-set selection into the link parameters
      https://gitlab.freedesktop.org/lumag/msm/-/commit/b8d3101f5849
[2/2] drm/msm/dp: stop the rate-set fallback at the lowest table entry
      https://gitlab.freedesktop.org/lumag/msm/-/commit/57194293016a

Best regards,
-- 
With best wishes
Dmitry


