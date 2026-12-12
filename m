Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAEC606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kd4itvAs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=krYKlOKE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB61F10F15C;
	Sat, 12 Dec 2026 23:19:25 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26DEA10F143
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:29 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaZBx2222309
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 pOzLnoCZnPAMhkyv/YSeaDUZpK8L3ZKC05erjiXx26w=; b=Kd4itvAsXOXwQV0O
 TYLE2VO1cRpvPoug85wALvY0YiQF61rlr1yJAdL6h3JrhS4a53aIzd7sEIH7RyW8
 I3lwXijdaGbFI7rL+ZBGsvx1evk465CSpp8KpdPPz+PqT8DDB1OQ9sj1Eo4uJhRD
 XvFdQ16MkN8CwmPmH1N5kx5GxqiUgiqLk0Wnn74gKTybySmtIzT6aT1tA9M8uN+8
 B3nFeUNnvtd1+PKtKgghEPz5qfuNTHtm5Mp/pwleVp0v0XeM7fVUY93QE2qj5fxV
 0KyUL7e0h/aFUqdVAUlR7OPhWGkLe3tp1q7eTXI+NH/IL7Gp9BzWKrP+1bhcGIiF
 cr45Zg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrhn0w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:28 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-537548d4bc0so58483391cf.2
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117507; x=1797722307;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pOzLnoCZnPAMhkyv/YSeaDUZpK8L3ZKC05erjiXx26w=;
 b=krYKlOKEVxKSK0eYheLtFeLyd4tvZbwJQa0CBHVl+1qrrVXQjxdH1ubBZtPtQyaJO/
 MT+p/F2s0iyPjrr6CLzjRk/gpjIJfenE9uAWvpLdEXV7OQ0UW8QLsw3UrFsZ+3aIk2Ja
 Ot0z/fh74+acqG5laRWif89jICgnnVL1JDDysfw7G/Zd2b2cPTTOheDlKd2aigMMYyHQ
 ZYhY9lWXn2ccNbPiNlo22jDSKoDwzXtD6AaeYOi9yynBhYBU+Z78YiTXo/VLWZfrmdXW
 ku+UMes8XDBxH5SPmplUWf6UT6YFVGYITn9wpEonq85TuYvFQvRqyvAPfXXRgl738A+/
 Jzsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117507; x=1797722307;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pOzLnoCZnPAMhkyv/YSeaDUZpK8L3ZKC05erjiXx26w=;
 b=QfFsESoAwrPVvwcbsWjDdgYaeR+ftPj+SbhfVKCWPZpsLXApee6FJWxS/BlYne+p71
 H7yAHpmz7b5sAYm3ucboaCEzfo9G2nRyEJh4fnpDqrDIjwACbVeQIfCGb1pkXv4H1VIT
 EQVEYXmEqb2tPMU6GB1KUg9h3eC2T9uqRffhhAPB5rvgzhi3NDBVaJASxJS/i0dX7N1w
 tlBrFiRrcjcVh30sgzuvHAiQ1ERIYbnbpFLOj8AsXFDKGfOOPibG7OUffYDGKVZg9IK6
 5Luyv7RJZ4yjaXJWCN55dvzZ4G6F08H04f/meiukbNDkpF9yf48BJLoSP7wIkAZoeP2d
 UwRw==
X-Forwarded-Encrypted: i=1;
 AL+hErEkSqmSPynJ0njuiiIifhizihJDxkJdonTSdxiO2TwNd0Hwo3Y/1Ty4z1Q1bjwvFUaUZjFPWceVcuo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8TzHHdMKM/CA4GshSVjLOR+6j8oBLUXPN7LZ9v18g6nci6h6BX
 WWV29X4q5WzPOsAs7AnkdLRNwahPYXEHtmJU5g90uyktdtrsaLOTQgs4y1Keoi6Et/EBH9jymRi
 Cvukg1HzYXjv4H+RXc0TgF0JUQi3LnIr2Q/QySM29dgWJtMRFP2UBlzXa+S0Bg7omNXbOHIk=
X-Gm-Gg: AZFdTZcJsXfhRtmd+fAAzTE9afo9Xp0GMxnAojbjv+R1XJymUCuvx+YnZMoQtxnnx9y
 7OFoxDWkVR0Z7g908ssczmMJ3HaBsLANuwW8MMnQtgQ8d2VpFnx0+ReQH7sbkpjuJ1QfIX3gzb7
 HBW5FfgUpnRjC2q8LANrxzZOeNNOOQUnqKOV0T2gqPg0D6URvxKRkLbQViUYmiTQuN1C5MTad5w
 Ot6dv1hVDA6YCY2GqBtzQAmcoblPyO/08zywuR6UuD4/UmrHpZyEFOgeGAt2q2nXs3vqLKP/Rdg
 saPxND6E7+6OYJ5jmIGRBeAi2ox8NUo73iLOaQTxEC0Uk8qJ9TZZlF5NbzCwT4J4H8MPBprSV85
 G7eLiIVPlF4sFg4tGLTHtCx2kmAjxpKnv3PiGkFLGZoVqeYxUd/nQYPKogORWSDcvdnKq26BTG8
 8af37melBuU96Q3YtZrGMpftjuGrm3MEpH5jxTniEdS9/42zuU08bsSZDr7hlA7Q==
X-Received: by 2002:a05:622a:1b90:b0:55c:5ebd:8823 with SMTP id
 d75a77b69052e-55eab5e2834mr43443061cf.66.1797117507606; 
 Sat, 12 Dec 2026 15:18:27 -0800 (PST)
X-Received: by 2002:a05:622a:1b90:b0:55c:5ebd:8823 with SMTP id
 d75a77b69052e-55eab5e2834mr43442761cf.66.1797117507236; 
 Sat, 12 Dec 2026 15:18:27 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:18:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Vladimir Zapolskiy <vz@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Pengyu Luo <mitltlatltl@gmail.com>, Alexander Koskovich <akoskovich@pm.me>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Kavan Smith <kavansmith82@gmail.com>, Jonathan Marek <jonathan@marek.ca>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm/dsi: Fix TX buffer pin leak on command transfers
Date: Sun, 13 Dec 2026 01:17:44 +0200
Message-ID: <179711279318.3092400.13306622679619902920.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126141942.335280-1-vz@kernel.org>
References: <20261126141942.335280-1-vz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX8TOEwgonn9/x
 5b5zgM9+Vci0fEbyKIfF8mrCN5V9oE4TScOqjvYV1ulxHKhGvG6VJwBtST9ipJ1pAQfBztojR2M
 Gy0RrJnRnFsmKzY63lSl2uM4yfR7S3PRhifbkAj23nlt7eISt2pgk/AYwk4y0rxxxveLwmQ60Ut
 1YrKv0XS/KV+M2ml5bZJjfRtSDGJ2Fx7OkhWaL5WXub9HfbVZv9SJIf7rlgX3QGsCCXDtOIkhKL
 kwEA3/vn8iinTS60cp+lHir0cQyuICpLvD2pbvThniQmwCPCOHcy01pZPZP9OQpMVYtQ7/0MSjR
 1rXMwxpoDn0iVIUrDZrNm2iJ9lh/KrrGlW5otC2rkLFczSMUpH3rGr1PyoN5K1/KzABh6L/riUn
 CcT0lBiWSC+zk9BWjzkhJEFfl5FwvZLjXd9pwZrFP1HIf2p2Dlx1t+lVzzhv0EHEu51uiBpLVnC
 Mji6PvhdlzPNL7ClKFw==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1dd644 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=e5mUnYsNAAAA:8
 a=ecfqNK7sj-ePWU8nbCEA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: moP0azmti-eotCDB6ZMmLlsiEQYq9eDL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXwGjsQR4uxS4m
 xyBRoFW6QBLP4bjEUQhCzYtNtWCxUa9g9XJI1IzR92hhQOf/RL0i2M0351krE2T+AeLFchSo/GT
 8bxcAtOqwHWdLVt5SGw+3p2fp+7wAWY=
X-Proofpoint-ORIG-GUID: moP0azmti-eotCDB6ZMmLlsiEQYq9eDL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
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

On Thu, 26 Nov 2026 16:19:42 +0200, Vladimir Zapolskiy wrote:
> The DSI 6G TX buffer is allocated by msm_gem_kernel_new(), which pins
> the buffer object in the KMS address space and returns its IOVA, but the
> returned IOVA is ignored. Instead dsi_dma_base_get_6g() calls
> msm_gem_get_and_pin_iova() on every DSI command transfer to get the TX
> buffer address, and the buffer is never unpinned after the transfer.
> 
> As a result the pin count of the TX buffer object grows with every
> transmitted DSI command, and when the buffer is freed by
> msm_gem_kernel_put(), which drops only the pin taken on allocation,
> the object is freed while still pinned:
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dsi: Fix TX buffer pin leak on command transfers
      https://gitlab.freedesktop.org/lumag/msm/-/commit/7026f9d39493

Best regards,
-- 
With best wishes
Dmitry


