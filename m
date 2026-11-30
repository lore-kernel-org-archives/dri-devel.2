Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A471E606A33B
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KyMCzpei;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LD6Cu/AH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05FB010EDAD;
	Mon, 30 Nov 2026 08:45:26 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 070BB10EDAB
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:45:14 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5GJU52039608
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /nJODe7nelZaiuyT671FUpvRXTNczbpOCzeigeJeN+U=; b=KyMCzpei1v0CghvN
 s8FNMUTmphdkZyF1xBHSBzwNULhyb2y663lT6X6NZDdNLzgdSovSG7gAyBMzQ62u
 JZouC+32Q99TIfJLUkC1my8xyp/+4laqoDcwxdBKZEpwkyC2HmuKwK6AuPVKcHWL
 XbQR+p6nmcAVzpP34M3HkXpeN5oP3Iyq8c78DzaoDKrEwxye9bFmAhN34wGMNd3X
 3TzeArK8JoXsXKQKo9a7sVVJgGZ/7QKZM2QipnEKgrenU09BylpamZ7JmK0Nv8Pe
 kI+UFRGK6dn+wd76d7mgy9sNNVqWs9qrHDUPV2LkDIyUs/4aXECA1s78y1yLCyLO
 t+Ivyg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qursb6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:45:13 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-54e4ecd1b4cso23261041cf.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796028312; x=1796633112;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/nJODe7nelZaiuyT671FUpvRXTNczbpOCzeigeJeN+U=;
 b=LD6Cu/AHmP2lL64T8KIKpr2Fl7GKLsrZmYUMk8UbXwBiRApeDLGOyBQLZVUoqAT5i4
 So2lVmaBbV6wZBrzIvB9+ykuK1N2WrS0JGUeghB5Rv0qt03yWXYtBHDSQLnk+5gzosjI
 z3O2c6PlBd6R0y+4gzgS8lWYfpEFHJOLJOdCccZQY9rZ7Mo+UivoGyyjtrOKFRJmwWRt
 RytbJgqRr2uryRhFg+jOf3mXWvoG9EE9IO2LOUTJh2F5f01MveL0kaoeb9OmYKLOFznX
 qHc9cdQHmTcFQ4FTgpjop4cK+jOnn/4U6jyLD4dhWu81KAgCqtNrPoeu7z5QJIjSbmV2
 H1oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796028312; x=1796633112;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/nJODe7nelZaiuyT671FUpvRXTNczbpOCzeigeJeN+U=;
 b=XgThvE5ldW9QiG6ZTpdRxbUlw1knuv3UjWNYm3UccldkfYTRqmFBv3GA6UNzg3VF3F
 nZkwICamLiiYVL5pc5xIg1QJi/hc8QLZJDfRUJl0PWnPel6R0aoQa/FqSOGcLWgunkNR
 +6QTXIxF1tWq2Z44VdcI9PGF0iS9Fgk4W5IUXFA5v0WjeDGfxbRfOsSxVjXpypxP+iy3
 Po9SB1C/KlRzOM+qZtqo+L8xUgMKmsgO30hUhYe/FnWgezTkjgI3I3zrALmHcissogaa
 hPEAxlyogoF7zQjtUgvjFXsvIBIUyADEXBxzO1rY/lr4MjGt/tjb91++x+/S4jcKltOK
 twdg==
X-Forwarded-Encrypted: i=1;
 AL+hErEkHv5Gk/yKXdqC5x93I/pfgyuB2RvEgXBaqKS+RFkOBFqesYWx4ZopS+yNysLsY2rE5PeN8fDlYdw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8qjlLz9dwFnOMGdxoFgb7xUSc5MbkESHqbUg7owPh8EGIC2RXP
 Qi2YTk/bXAq+dUI53v5g1U72kAyQ00uOh4AlnxKyHrFSs1DQyEC0p00VmL6DHUyKPmyxZhAp5/r
 xxl/K8XtlKghm91XP9DCHJg5Ng6ItsyvInrwLptcru6AptjINVolFU39lL2Qz0afYrchrOHQ=
X-Gm-Gg: AZFdTZeMDnV6RfnKiRlRsLI4Cyq3ZaRvWbNvr1pIszkMvXlvFpt4IVWqRj+64SFG8tW
 Z8tYtpfYW7tx/cpJstvdT3oD2Dk/FdSjTwrcXCwGWIUgJidBSCa582+aTJ68kOJClUK2CjXZTtN
 ttOtW9Xev/H8kkPHjNPrttIoU1CvtlZ2pSLY+SIxqTucWA3pBt9EFF34HJrAue2sUVrpdcYYyWm
 ut08IGGseCF1K/z/1B4UNXvdLtgdQZCFGJHGWdA7ohI66J4z7Zzxla+kuqUymU2FPpgOCg9R3Dx
 d4Z7zqnU+7S9AjPj+XAMqO0NLno3Pg/m3BKM2WzTOfEsJILtBB0OhHaIcHzyQ7AsHSsLXRQ+z+6
 HTXizQPOePvqAiu15/UlJ+co1g2KwSiA06tqZgOo3k27uX9t7PLkI6tLN5KL1PGZ55M5Tz1Y=
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id
 d75a77b69052e-55d76aba659mr654220341cf.5.1796028312333; 
 Mon, 30 Nov 2026 00:45:12 -0800 (PST)
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id
 d75a77b69052e-55d76aba659mr654219691cf.5.1796028311882; 
 Mon, 30 Nov 2026 00:45:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c51a161e387sm624361166b.47.2026.11.30.00.45.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:45:11 -0800 (PST)
Message-ID: <ab294cb2-2368-4563-a881-398994e35ac9@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:45:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 01/14] drm/msm: fail the snapshot init when its worker
 cannot be created
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Archit Taneja <architt@codeaurora.org>,
 Kalyan Thota <quic_kalyant@quicinc.com>,
 Vinod Polimera <quic_vpolimer@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261127-msm-kms-destroy-fixes-v4-0-242b0a3f8e47@oss.qualcomm.com>
 <20261127-msm-kms-destroy-fixes-v4-1-242b0a3f8e47@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-msm-kms-destroy-fixes-v4-1-242b0a3f8e47@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -ZH_-2ha7ZnaLIp9_-8KpMSE68UHdnJI
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d3799 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=FCBZkvyOtC7raMs1aTwA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX0iuHDRWveOue
 vbdHQd5pcz9XiPRiwXnXzJ+7HfqYN2fPhhF/La8qUo6aAFi55jJ0EBAVceiPzeSsUh7WnWFRsTz
 0dDfwd9Mp97B/FtLcP+RA/kNjCcClXIuVjPdsC0lIYsBgAnzIFzpgsLs9HV4vpvi8ObKKTsYqV2
 UpcC5dYE6l24yIT41uVtOH1CzHKfD9HRwXBVaunzUBdT6Ec5/52A3HQJlDmt9/oU7gh2MMfOWA6
 xIbe2iM0KTqbnhrqvAWwobPPNDThSP5fJd4fMWFDj3MAUatxf4ogv7oLcxWFCSu9VVYnGm9wwhL
 2CbX9A0ReBzE2CAHN7dcWDXHr7J3az4gQC5osaycxDV9/+D7gEPl/6AR6KZh+93KcSmNZ2UZ+3o
 xeIFV9Iu5aodrbZAxZvSdWBU2vQsBQQF2oBbweVXjDVTgzXroJlHHBHbGUFvJlUMVpRNMvtV3JL
 KH11JjLkixQIQ9u91pg==
X-Proofpoint-ORIG-GUID: -ZH_-2ha7ZnaLIp9_-8KpMSE68UHdnJI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX+rimS7i6cUbK
 G/EDSiV/yjcW60dZRthbh6eqnTpP1W77IWYl49LWMLwn58u/7XY49soNWNt8NHrZfWKZWvwocfQ
 WQR4inMBklbH8N2S7GyOSMG30YwqwLk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300034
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 8:44 PM, Dmitry Baryshkov wrote:
> msm_disp_snapshot_init() only logs a failure of kthread_run_worker() and
> returns success, leaving the error pointer in kms->dump_worker.  Both of
> its users then dereference it: msm_disp_snapshot_state() queues the dump
> work on it on the first display error, and msm_disp_snapshot_destroy()
> only checks the pointer for NULL before passing it to
> kthread_destroy_worker().
> 
> Clear the pointer and return the error instead, so that the KMS init
> fails rather than leaving a snapshot facility which crashes when used.
> 
> Fixes: 98659487b845 ("drm/msm: add support to take dpu snapshot")
> Assisted-by: LLM
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
