Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37046606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DPL5Jyme;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OEF717IU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AEB010F137;
	Sat, 12 Dec 2026 23:18:19 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC0EE10F126
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:51 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaKAp443527
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 81UWIyHdzoJB30+UJN/cr4UQ3QE8xa2k0M7+772/kRk=; b=DPL5Jyme1Fn4LCk6
 dG6QvV+aYd0hFAqRw9lE9PXDKX4CYVn0A7HrmLigVxCgfxEL5Ug2+5YOGvHmrZpM
 3Pn5oXXbWhLa2k51rxX3xZEkPA16VK7AYiYXw+UDF3xN66qhE2YW5Prys1Yks/sq
 uC7ceK8SGh0WuGlXwr3UwoBVxRhFKUPNtpi6pW0r3yiSMuly5mDRdqWAaUvZGuzP
 WcQ7kSai8nobmEMSh9ENnar4n8YRJw1A5wbSGToiIOUjHiGNI9wdwFaJCH085G6N
 vElTZ/r2+zwtCKKTZH34/Z5ebkTChhLp9jRx2pKEjWmSTQU09cVnfgr6Fa9YRYFv
 jRKu8Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt1m8s-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:51 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-536778a8137so38105771cf.2
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117470; x=1797722270;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=81UWIyHdzoJB30+UJN/cr4UQ3QE8xa2k0M7+772/kRk=;
 b=OEF717IUQ+UIiHrT7A7cRvoum5N3EdKSuF6M26SQOL+oGro/QvxvXYWxRRKluCWQJz
 EYsOBMzFxS/W5k8IkB1yW10LX/RBPcW3d6WOReURao6oGifi5U/CkN7ffguGlJYtcZs3
 iiPWNIaiba9clMvTndT3rmN3wVw2xVaT1Nis4w8jBbPHz/D7nr5Xc5LKj16B+OqnRlqY
 XlviFegrYGmoN4QScBlxKYJMYaRQRPp+Ctcxu+RR52iWuJjsMUCTcpA9AsiPtwTwk6pE
 /SS7xem5zIuAs2EWq8mKdJrj+sRPSaxwvCfiicgQrV2Oo/8wYwRqJ/4zfuDmHBfbeYo+
 6CZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117470; x=1797722270;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=81UWIyHdzoJB30+UJN/cr4UQ3QE8xa2k0M7+772/kRk=;
 b=z6SR9XFnTbzWkN9rpaKEEBJhlwumxYwavM7DMGAsP5F0hgZOy1VreHR1n0QHTRqVmh
 6mJFBY5DKVwqU/O/1/jYHIHbqXQ3G+4xdbU9LcivD4mGs9WoYQ/WGaHSXjMT0Zzj5e8x
 kOwY4juKVTW5Ke99NWRB8b4vLD3Xn5M4HvXLxtRJRTK5LG6RmIHckFrY5cZ9GG3NmVK2
 sVtwIWX9esmAcHHcaj+dcmf3GONWpHLZDy28ZQnz+fuPs33vqCnuMbgdZwFfhC70UYi1
 mZabcCac8uR8U86ZPrtXKbiGxLFwU2pc96kpjMJhQN1Spn6i5Yotk3KBukmKtW7O4Ot+
 nBKg==
X-Forwarded-Encrypted: i=1;
 AL+hErHFsvh+nMgHU8YmjlQtIfEWr3a4vIi+hn44LML0gMh+dbW2NYGQMKUEJB6sOP3rVqrqfMrlkszOmCY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8Ia+xsAJv93oih1MSHXkEBRTM36ycYZFEK1PUkt+t8jDTfgVNQ
 GqDeLD/CwmxZEBlThgiVZvDa54H+fI595SBCA72570SBIhC+XqlJQPsrLSpJlCbvOFVUSYuNPzs
 lI7EcgW7k9BQq/erGF5bmNv5w1sTfwR1aFixB51hcQszXxBJ1UvJTxKOrZgXnD2gvg2akxcqg+c
 qtTE0=
X-Gm-Gg: AZFdTZdWIdtgBAksY1ZRgUzQ+bDcvImqPE4Xw0CAFBVhv2yMSMq2ZQk+GX2LUvC9DkQ
 ZX8ieYYT/ovLw7JK7YzldeCxZuUBCVMdmjy2gAR+WDU43Ty94XqxdfqhoNd4O5GOY/o/JWOKPxs
 W7HyBkYeC6EYhX0EB4S7t62vlgNIU1IvcKRBnb8Y9kASX3tMCjGufy+fiMqPeRhHFSQcWNWITKF
 uMPVObwp8Fej6P22iAE+eD5a3WJ+oBZVO+bmgRw5RObF8qRD4b7S5QEqQTJzAiya/X3kSnYHdTm
 2RXH7WMHCOv2QnnuugLL7T88X5iK6q6CoHvqIYJErGhnD/n4QBiosmrolU2lui8VWVlMGdwU9Vd
 KXJzBxB4pvPs31IqE2nMvDi2ueTFnUjterTXjZjOXI0uMrVgKAXHyvb2dTJzezFUURiSZXa9o06
 cMQEEvUqKweDnUWvz7smqueVF1Ti07XJYmLLhvFqu1Z4mT8HIYCVuO6mj+8UKLiA==
X-Received: by 2002:ac8:5fc9:0:b0:55d:2d38:b08 with SMTP id
 d75a77b69052e-55eab59aaadmr36938241cf.29.1797117470346; 
 Sat, 12 Dec 2026 15:17:50 -0800 (PST)
X-Received: by 2002:ac8:5fc9:0:b0:55d:2d38:b08 with SMTP id
 d75a77b69052e-55eab59aaadmr36937891cf.29.1797117469896; 
 Sat, 12 Dec 2026 15:17:49 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:17:48 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Ian Rogers <irogers@google.com>
Cc: Guodong Xu <guodong.xu@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH v2] drm/msm/dp: Return MODE_ERROR in dp_display and drop
 dead eDP check
Date: Sun, 13 Dec 2026 01:17:30 +0200
Message-ID: <179711279311.3092400.3395876463746444886.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201174206.1431879-1-irogers@google.com>
References: <20261201174206.1431879-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1dd61f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=e5mUnYsNAAAA:8
 a=5VMRfbxfa0H7OFmhf6oA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXxrmFgUvPmq8w
 UQ2VaDH/fV/Ym7k8tDF3snZ9agLBCNaJV/K01V4I4m8k4ZBEns5qpvEtlLbL0bmDVVSzcJXwZqJ
 Fvt4u97pdsoMuh6u4T76GHxtjchAA8cwlQikz5lqoB8JOdgsfrbIN/S/HXRjFc/rdjd7dGZY5Rf
 yh130H0WBHniWpCj869Edx3cPUeuJboNIABCByCe677OuNCX4I/CWdnBE67DMFmDlbTAuZpFmPU
 +CQmVmX3c2ZEWhuyrVlyLxb56tgNUWvhnInip+siopNtfqIuPr+KrZAJ4I7oqPf3vhLKDVSWJps
 WNhNMeLyFb5ext3ewZCqZ7JNbc7MbU5EP3+N69Cu7DnKKGz8tIZfamMheIz4WUekEUq6XJZ3HRy
 +IxQVKnfMiXWGV6XzaQiO8JIvD0eoGufuqV45F79Y/IyQW0v596Q/dBKAOiPAufKwhQqT5/XvX0
 FiQpLmkk6sKOSPMQs8w==
X-Proofpoint-GUID: jvFO8gVaoI5H3HJ6EvGgDacTipL2mIML
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/fmSVkj+lp0S
 ZamNN7N1U5ZTclk9mqCPR1jsNJrHA7XYAZeslCQpIofmeDwM9Bu9zjj2mKDLGv3hMkoO1tvuHcM
 DvVXhMqIXXsRDriw342Q/1MzcpXFOlQ=
X-Proofpoint-ORIG-GUID: jvFO8gVaoI5H3HJ6EvGgDacTipL2mIML
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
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

On Tue, 01 Dec 2026 09:42:06 -0800, Ian Rogers wrote:
> msm_dp_display_mode_valid() and msm_edp_bridge_mode_valid() return
> enum drm_mode_status, yet both returned -EINVAL (-22) on an invalid
> parameter check for !dp || !mode_pclk_khz || !dp->connector.
> 
> Today neither check can trigger because drm_mode_validate_basic()
> rejects mode->clock == 0 before bridge .mode_valid() runs, and dp and
> dp->connector are initialized before mode validation. Keep the guard in
> the shared msm_dp_display_mode_valid() helper but return MODE_ERROR
> instead of -EINVAL, and drop the unreachable check from the static
> msm_edp_bridge_mode_valid() callback.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dp: Return MODE_ERROR in dp_display and drop dead eDP check
      https://gitlab.freedesktop.org/lumag/msm/-/commit/6535de6c31bc

Best regards,
-- 
With best wishes
Dmitry


