Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A2E606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 18:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gTWSlBPH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iD+80wY/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D81AE10E6E1;
	Fri, 25 Dec 2026 18:19:20 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FF7410E6E1
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 18:19:09 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BPG1aaf1939966
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 18:19:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=KLqqJUoQioKM3Bx6kavIr6C4
 9cNmDoae8Mec/7IEuJ8=; b=gTWSlBPHc6Rn7PgWTe/1sbIKEve0frEXfoe+zD7D
 /GDWVKJVYCBtvLwKeiAfjTAaram5Ow7OiW+amIULrhTn60nPdPeL37bfrCqu+tUv
 pBR4wJEMHI9psYRiOemhgDXsa1rUXn5Q8ADXoDuM25sLsySUJf8DbO3yYcvwzDDI
 /DLl2PqRG8lW3F0g+kCnTNZY/Pe+ZYQNdqZg9TeDN7dFjDldmEuDFUS2Wj7mXZEC
 UUXxm+1/XXzUWRtV2HS7TNFmc8JgnytTesg9uZRNl/LmULhk4Gn+psTeE6Ab9CzD
 KB6k6xJvP8r+npRPO6187hFXWH3VSBo1XFPHw/7iKQz48Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndkwmg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 18:19:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-95306fbeb58so16391585a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 10:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798222747; x=1798827547;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KLqqJUoQioKM3Bx6kavIr6C49cNmDoae8Mec/7IEuJ8=;
 b=iD+80wY/lqKIIviUaYNmZLKvnxAktFpRa6SXQr/aZRaJeuFVMlP8Z/wLkaeJ82J8KA
 P+R8+XfiFFgRlo4f2zmI8fvRMLmgZWTgoUSjCFyfGs8Px8yBgVl/BAp3Vl4lp4Ws3Klf
 x6a6ncFYDuZZeSXtD7MVNwZin08HkBSGMIIbv7uWlCaNEVgNPz9W+/pDPeJSHMf7LKDo
 2TCktOsPCp2qgtjz+sv8gjaDJne0D/pcs/s5tE7XY3HWJLCz0OoxpRqz01zJxCB1bTsR
 CtWD2xHP3BDPiihMWJbOGy+tw7iD3DAx5328EtzPnYnVkDHrNx5xNEazLXOvXFamgnRu
 JWRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798222747; x=1798827547;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KLqqJUoQioKM3Bx6kavIr6C49cNmDoae8Mec/7IEuJ8=;
 b=V/YSv58wNNDjJUImEHGuzhnmfwN2y9yTX6UXmeYQO5Fcs+JPG9poiJZj3/O8OeTjc3
 PxoAJf0khpW9ICfrDpRuhiPSN6ChxYLvbSHAhYvZYkFumUi2+VFEHxkQWIcgGYDU5gt3
 Nu7U/X4HzdSVqTU1FCF4Xi44J7Fm6+mf3uHi6eDJBh8uNRsuV8C+yAX2P5X6SUkBmh7J
 F5PBoDLn9861WWZyDLuRlP2YprzmrstaGtTmiEKNMwBKQcdsRfJFp4/eTlRUk1mDGlKW
 nrxGX7lfdy0NUNw3wxgD76xgmVGv9fVGgRxAB+xiM2D+MPxRggEG6wF53G1qCFkfLrFF
 gU/g==
X-Forwarded-Encrypted: i=1;
 AL+hErHysUmIS8P+KzwoRqGqGqZQPe3StVsBL/tHLLemWA0KamYl5HQ0uT3gDH5drT2dOEBNIaAfpTfTmVY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFouuUbOuKZwfAeCqleaN9mwkbvDLxmUDwePt5+viC7VS1ZCb+O
 2rncAIqFqzkRhHAfaI0HDAZy0dyGE29tMQJPgsEA0aCIzrsSRV9KL5bWl8u9IyEGubEj9Dkfbxe
 3TH4FUyJTKVa42fpkWtvO/LO3/F7gHA/tMyfVUpTXgWkI58El4zd9Fa6TEW7dR0Fj/pyyMjc=
X-Gm-Gg: AZFdTZeqLKGyA1VhdSSOQ0s/YKlcWrU3aikyuyArjP3Pvex3xDSgCnd1EwNqIrd9kxo
 YZyxz1WS1mqnDXe5OlPH4BZvwqLUX0//W/U6tXzwJYZCzF2L6eZRZf8fTxMcA3fl3bPXcQjRj56
 dhKp3izRYU45bBT9yWWfFX9ynFJu5GQgGa10Rj5guYcTz5WeYyxZE2xic7nOvVo7F7PCsy1D58z
 HqmadIu/oyYimjWBdVVTsQccXiDavoQzBa5lib9CpZO5lX7ht1F+irvGSFyPEYjedY21Jquhoea
 oaE+rSh084wXMwlOghgH5pIvTMj9Q7viKNc2JJ4VzPcUe97AD6xQzGpQmPXuNk3098F3UUvPk3+
 vvTibaLxpyNFgPd1VANq07mGup2e8MvNqkkXZIGneId5oLlW+L5HhyLEyecZSSZHPp6ZQhOAWuf
 RyXYRNvATaUcjpP2Yl7h0LgGKFPcOWhxj3jUVwYBAAGR8k8afSoT4LGefxBPne5gm8kV0PDfR8
X-Received: by 2002:a05:620a:f03:b0:93e:c12c:f147 with SMTP id
 af79cd13be357-9562c0043f2mr2388959285a.81.1798222747536; 
 Fri, 25 Dec 2026 10:19:07 -0800 (PST)
X-Received: by 2002:a05:620a:f03:b0:93e:c12c:f147 with SMTP id
 af79cd13be357-9562c0043f2mr2388955885a.81.1798222747143; 
 Fri, 25 Dec 2026 10:19:07 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3c2557cf846sm25698761fa.23.2026.12.25.10.19.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 10:19:04 -0800 (PST)
Date: Fri, 25 Dec 2026 20:19:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Liviu Nicoara <lnicoara@thinkoid.org>, Burke Cates <burke.cates@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, David Airlie <airlied@gmail.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, robin.clark@oss.qualcomm.com,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Xilin Wu <sophon@radxa.com>,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Message-ID: <3jhunpvvr44j5ubthy56j2yktvgbodhyibcrz65expluomeli4@sqlk65pwhkko>
References: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
 <20261224232857.5670-1-lnicoara@thinkoid.org>
 <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX3r8gHrrtKKf8
 ZF+HArAg3Ne0gDtcmygOvWnYink6QwaX8sT3Yja0fC0rPv4cbi5ahhPT4pHG4UQRuMFCx6AhlgG
 WaotFj/tSduhGNI3rRz8XtDfu4vA5QQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX4Fca2sHw+7oQ
 NYePigXsCEFTzxnHT+h49ENiqrWLgzYM9Lz3S5agMTcCIgkQ3JoBZz3knkACmiEc+keBaLU9EIc
 VOoHzd4BouYxsIvcyrY/taZQ7C9FFUApynXcvAcCI3UbDPplP+LiVgBSWrlmZIfrHsDZMhCyPbf
 QW8o+fiA1HtEnGCea+oSqg/vXiILIGUg7N2d992L6DGW8F8wDFkwjx8MX+GYMq0OuBbFgLjviM7
 q1MjL66334JjgPHca9scvizClFHi2JgRSdNsgKXfk+g9sLsPBVeEiAv/1Y7Xzj1ieWBYhGGc7Nj
 ep0C1qL7DA16m3MGQqJBgqAlYzNuzyTga4eK+Qn0V5KTVxRYf82CIJUHw4Eo24j2wdpAx1uPN7K
 2S3KxBuC+IfCVzR+Ow98zXbSMlnjrPZ0BE7A5AJ358MbhgiAjrUTAM9J5auY+Oq2U1y1wmjizui
 9pXK6BgA6QKLl2KJemw==
X-Proofpoint-GUID: 0mfd6XW5Ul9Zn_WEEu9wz-iuqpUvZ8ks
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2eb39c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=KOsBq0R2AAAA:8
 a=edmAom6DnboRwdwsD7UA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-ORIG-GUID: 0mfd6XW5Ul9Zn_WEEu9wz-iuqpUvZ8ks
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072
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

On Fri, Dec 25, 2026 at 10:19:25AM +0100, Thorsten Leemhuis wrote:
> On 25.12.26 00:28, Liviu Nicoara wrote:
> > On Fri, 4 Dec 2026 00:58:15 -0800, Burke Cates wrote:
> >> A Tested-by would help if you find the time.
> > 
> > Following up on my earlier status note: the organic
> > disp_cc_mdss_dptx1_link_clk -16 failure has now hit repeatedly on this
> > patched v7.4-rc5 kernel on Dell XPS 13 9345 (X1E80100) during external
> > [...]
> > Tested-by: Liviu Nicoara <lnicoara@thinkoid.org>
> 
> Sadly this missed 7.4 final. Wondering how many people will be affected
> by this -- and if the answer is "likely quite a few or many" I wonder if
> we should we ask the stable team to pick this up rather sooner that later.
> 
> Burke, Liviu, what do you think?

It should head to stable once it is merged to Linus's tree.

-- 
With best wishes
Dmitry
