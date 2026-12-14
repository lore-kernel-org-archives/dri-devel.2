Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E967606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLgASlHB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kGU+1Fas
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 980C810F599;
	Mon, 14 Dec 2026 13:00:33 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9947710F599
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:00:22 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEBHC55038997
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:00:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=9fud7WKectelakvgHmg4Y15v
 qhiVmsABQKHoJu5yc9Q=; b=oLgASlHBOi7VmUjm/zk6z4Mz7SyXp3ku0eDwrczW
 G57UVTcsEbO9G9bUmPkFSFLEhmfLMb1gzAWsWapZdPsqmqsQeg5MXQxCfLyFVBnn
 wyMqEbpPjHSv5QD76pOjGvZMYiIW3tKLtgkjug0uU+luejb/dUNaBMfO5fOsaQar
 /QyP0vmGd+XEW5dZXVWaUffXSQFuk5lUD3Buy0rkbrw0lJ52KhZc7mK6aUkiph5B
 8l6vvEtdImXkL5mxt5oYKOR2FL3Qzg9hyOknHUFfOCrTKiiD9TPboKY3sNynK3ke
 zlpOe6hkOnrl1lnHhWvjMnz828tyrB7GhZoUYpR17QKJQw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gw45-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:00:22 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-5602169ed7bso17064431cf.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 05:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797253221; x=1797858021;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9fud7WKectelakvgHmg4Y15vqhiVmsABQKHoJu5yc9Q=;
 b=kGU+1FasmwLasfLFlPG5tyum+/+fztQmYGiVkR3luOxdA9na55BJeH04LyR0/iFgu3
 TXM8IL2Z75BPZZ+b1+Q8j6DTIwB8A1ceCuUIxxChUIMqX6OvBPGv3KgpgZEcrAHcdx18
 HstYybivf7+WcyrCqms5WDj8J+8Xfy3QF9KtZ+llMRPVovbOGbbnbyf/wJmFW+o8IJaG
 84pdJOnFFwSfzTXy+mDNLlSqVZgy0cMzQM/iy1AecGXfXqQiL9sgPTZ7lh2C2vF4d7t/
 rI3ChUJAfgBJA3Vy8RnwjD3pUclGkyrLCbqEUnraS50uinsTudlRmL2taYF2TKv9QoCK
 arDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797253221; x=1797858021;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9fud7WKectelakvgHmg4Y15vqhiVmsABQKHoJu5yc9Q=;
 b=lfIUtOf/afcFIds1qgaPFdwPBqvB2wmOFIdYWqY2ZD8Z4bblZiWjqj6CnlFuQyqreC
 +mIsi/1HSTKxqYgtEeorAV2SiGxxa1JcoxsP5Ny0JfBU9Uut+1Dj4Tadpkoi+Kp97Pod
 0E3PGRU11A8U6OnAmIvcOXRM1J2oHUfmdjrSlSluOImvfcLegm+rfYChk19nftQ4IUNZ
 q9tBf15L5XTZDBhn18enbeNqVswTdBgtoz0mwydgaZEaYoC5pkSZRV7ZzTRMX6vHgPqq
 mwJZPwphnZkXz0Au/AuQCXSmGgXZ86aM/N6ROF0XUZXy9icvBFTgDFI4QWl6GnUUoy4Y
 SQEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEuZgs1C+hwCNznV9xfmYqZMzd9+tFUG127Ljqzu57BcLu4+LLa8KhSk/Ffqj2qDiY/Dzz6uwaLEM0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9jJefHUf8muZ3/A0O6jCTGLIQDLZ2zUog0/oz06XpN9Kuq4Uog
 6YSq4XwVzYi0Afbtk5UPJY4v5BYD9LzkHMf01EjkuprIvClSh6h9Oh8e/SpsQAykG00qmP5oXdW
 gG0u+bWgT1FhdT55TyqWU9G6BoRR0O2HxXsLOiO778Zj1grWfePCuJtrRs2i9z3E2uIcJ/XE=
X-Gm-Gg: AZFdTZfL61tZ5147R9pxiGI8Zc4pfoDLyMIqGxTI3tX5kqhwYhraewieSFZ6F/dSrlj
 5H9f/nsCPIChvRW6mzAObpyZ9DIylHju5G//GwiPRksZDefMXnxbD6NHWSKLFqz3mJCRsrtnnv3
 mr42bFx2Wr9/QjqWFFmlQ7UE7tQYeGOudo3dwYS6BdZnCrowNrCLEvnvSvG/JsjldQbAgvJl+qJ
 FbUVnn5H6HE4IBFWzQeYQfORo6SsQwy/aeb+yB8IvVireKDzqUW9jBPJKImTZ6HVhdiBSvbcWYx
 3KRrBnTXMe4oi2Ab/2pC/kgWo4lPVMkDh/yFClPl9HPwTzuA6B8eLns0REODJzuEnd1cwEGragD
 52k4AzRVqtthk4B+G4SQix8OIY7SYxWkuQIlkOfSK8hcgzaiC/ygzH2tPdw==
X-Received: by 2002:a05:622a:14cb:b0:536:72b4:b84a with SMTP id
 d75a77b69052e-55ea9d8b8e8mr131858891cf.42.1797253219882; 
 Mon, 14 Dec 2026 05:00:19 -0800 (PST)
X-Received: by 2002:a05:622a:14cb:b0:536:72b4:b84a with SMTP id
 d75a77b69052e-55ea9d8b8e8mr131857981cf.42.1797253219097; 
 Mon, 14 Dec 2026 05:00:19 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27c0cb9dsm257807075e9.2.2026.12.14.05.00.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 05:00:18 -0800 (PST)
Date: Mon, 14 Dec 2026 15:00:16 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
Cc: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH 2/2] arm64: dts: qcom: hamoa-advantech-som-db5830: Enable
 eDP
Message-ID: <jcdexxbiz5ezdto2u4javgewpm7yus7gukyam3wivuic63qga2@pnef23ebte5n>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fe866 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=G49hyfSoZsOx8YbeFBUA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: ih9u8EYVeHq_t4f8zYVaCTrJ-C_FZico
X-Proofpoint-GUID: ih9u8EYVeHq_t4f8zYVaCTrJ-C_FZico
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXwSU+FzY0fgmu
 TW3Uh8qrBJ5SrzW7N5FMQ5xHEucahzwmYNBKSXk3Tw2LBn/7y5NAQAbvivLKfIV4mQJhdrRQHbB
 dP82VfqWNnimkQrWQZc1vjycnl1IwlVX7oCU9C6zVTfG+FiVOkzlTGwr1Tlz5idhpJh8eQXMnyS
 lkuB0P5YkLLe1Apki+Vkn1Kps/DFHzNz0ZYlJVk88ZUCYXmzxXMb7D/TteNd12T36KMGe9icExa
 BYKjaubHchMXKllQLCm4yVolmlqfHsllbUXdZi6GVTxq0VsdkwO4HsMmbHj0sLFrsiv0EHVSFX8
 pmVl7xeilqH0iFRFXTk/jr62O2vb+Ul2lbEaGqf+vdbpCXT+q60a48z11Xxi2wUmpYMaP9TEzyv
 5RYBp9+GtsgusW8H4Ejb/4NjwGxlm7NosxrWl2fy1Kh4e9GwzRE9RZrSkNN3hIKJliRirjO4CXI
 2ueeV/reeHzEfQY3y7g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXxpHcEmPzDKP9
 eOwaJT4mB+2ZavY482TnZKJN0cKEZToX71DTl7oyNdG7S/ubm8yENkY3h5S4QttglgrZ3ob0Kh0
 CGWaAlrIxMmhsVSONV/pQqhZabYu/ZY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140051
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

On 26-12-14 15:17:07, Yuanjie Yang wrote:
> The Advantech SOM-6820 routes eDP0 (EDP0_TX0/TX1 only) to a Chrontel
> CH7513 eDP-to-LVDS bridge, which feeds the LVDS port of the COMe
> connector on the SOM-DB5830 carrier board. The bridge is not described
> as a bridge node, since it is controlled over the AUX channel like an
> eDP panel and is handled by the generic edp-panel driver.
> 
> Enable the eDP0 controller and PHY, describe the panel limited to two
> lanes at up to HBR, and add the supply regulator and the PWM backlight
> used for the LVDS panel.
> 
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
