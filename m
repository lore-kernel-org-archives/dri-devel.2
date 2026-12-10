Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A2F606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAvlE9uT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTMkH6LU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B04710EBE0;
	Thu, 10 Dec 2026 15:10:23 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7876710EBE0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:10:12 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAEWZsm3227372
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:10:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 TJ67ZKtymNVfoLXvZFd2UV4dDeQqQ0qpzgRy37ciPVw=; b=oAvlE9uTELpjM9gh
 tig28jHrhYuQ8wxNTJf8XK5DcZa/H6QkOtsXsbOsXay3ShzfAAvfmuaxzDB+nZE7
 MTQ6FWHy5gy2GHBlfv1+ZAZ2w/am9GR1ou6YHQbHXubI7SLfQv8grjFWfnY9s0XO
 TZfagHwUhssfHDtwpnP6ml/tbHUfMGyHFY99PgUVNrU0guS+IdPuouIqsHEtBkhS
 PGFlEnBL0N7HGiOWEULokeTYd8XVEYOwoBuSCWXA4G7UOO1CUc7duvfgzOY7XChh
 c8CQH58NS6TwfoB2OJVsAh/zzHtdTzndP+mApQqhzI/SxHQmxl1revylqLuwbA0z
 hI9arA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg85m3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:10:11 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-91256a7b7b3so10040786d6.2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 07:10:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796915411; cv=none;
 d=google.com; s=arc-20260327;
 b=i02MFczaSby21OlfEQiJ1MI1C866Onhld78u7eCU9kuisHZLwEHF/O8+jCg90RFjO2
 KqxzXJc8hZqAU4wiUi4Xu76g7ABSBO4KRJpyL+cIg6lQ+AtLm6qPf6SZH+eydsGTGtSj
 24S0I+c1tDOL/r+o63y8u8m7xmH+KRD2vrw9GDrwoN364M9mtIritP7r1DQQlOX1zAOn
 JBbimFzbVJQJZLvuOGNMY3CPjUOWtD92euoSOGRuihE7dMvFMLysTxsgrXYoWWWxRA5s
 F+9DRpiKvRkzkcmRqQTOIgNtt6RAjkRRUEbvGXNNFjLKGIdwT8sbZccjXzfgmriTv/Am
 OjmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=TJ67ZKtymNVfoLXvZFd2UV4dDeQqQ0qpzgRy37ciPVw=;
 fh=JsRrDT/pTY1PguoY3WaseePVGdfdKEfKGblTow1g19Q=;
 b=s7W8lXAn6OdOFHthXnwXTORCMkqbFaZzI6eolllG+mgkWs6/lbERSc5kzs94JWxP6I
 1sjBhtyib18jwd5oZFhP8sl1LSZoP5fPlBl2+XaJFCVEQEkRdU8ibL3SOwBQA7Z2G5c0
 1N1wmNggmw0VD+QLGfnRkeNT9IAjUWylFxkmvgEAi6ylF8luEBHH2TJFktKD1ffSvznb
 acfTv+NLEeElYOM+O5fwa4ZVhrPkoPmxauuhK6q172duTwf72zynuD1oHbpg7GpK7/p2
 6ot8mBRPpEx8wryPKKWfCx0y4pgFw7fV99eu/gIBhOj0yTODxXLk0RwDpkJu8vxsxI9b
 w5Qg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796915411; x=1797520211;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TJ67ZKtymNVfoLXvZFd2UV4dDeQqQ0qpzgRy37ciPVw=;
 b=KTMkH6LUns4x8WQ5rh9E9PsCD5GD+scJ4+EJ/OrbfzherWgHrKfeMj+MYmjqLHmQru
 3479frxXpGXtUyzuLhnC/2Hv9MnPbGZCJe68X2K9RewPTTB5LW4L+ke2/19BTRSP+jPa
 4giXHtaUHGdgUyVaRjbEtOJkK7N5upKgNucDdMnpnLeu4PfTLiGbkMyMNMBQYDO8B5po
 IcoZj4a+VFkQTrPbZXIzggNARsX9O6nLoyLvOgD46lKxcdkVO5nSo7kn7LI8iOA4vxd9
 UlGvcD6uGnul73covb03ygTUqliTzpeTtDgmDr29+cySf4IdQXaB1MXAzVlmokpgveao
 M3hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796915411; x=1797520211;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TJ67ZKtymNVfoLXvZFd2UV4dDeQqQ0qpzgRy37ciPVw=;
 b=apJeqHHai9ZmDtWyXqioOz0xK4Uu9bj3oWjBNLVzgQzcrHLPsNfsTbmsuc2rze1qvv
 32IzXAua6kImuxxfTvcnr+sCVetvwODaFLTqKRGO/Srq5wkqI+bTVoWj2BTd1qyjxEAn
 m9h/wAosHHYxx0F6wzQd9dqkWFmWRJ92W1vFhvV6MbNYdOR5ZVb9sEtojFIEZdkD/6lw
 dzm7UpcZiLUW6se91vRc7/iLzC7BFA7pXuln20h/foVbjP120Wwk+Xke5BaV0PCiAXBK
 PQSJ/eJK+r15Afy+dQhpqSR0CAUAqfRFmIoWd5l7wwzDgtS0reLVi2CMEBRAO04RC8Gs
 t9GA==
X-Forwarded-Encrypted: i=1;
 AL+hErEmAyeDEARulbdByXT8HkL/xo3yaM6YhyWBfje9ZkzszPFqSwY59bvyb8ZzWB8PJaWQ3+06seoXdrQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEiM8GDELpKnEx76v5GWknF+v/RzhBx38DqRxDrzDmHTU57Kz5O
 rUKOcJIzZO3n1Uth0EVbXo7gUnI8czrjVAjZbbuDfLKIG/LCFYh5XtWvAMkMjpGXvxnF87n10tF
 miNY4KrjOlXAnqothbWWAEpDPQmx6QMyANZVrCGloxcELMjPHnse0r6wqmgc1gWa0d1Ro5X+8Cj
 sTHFp1O2PrF+6KXiMQVksfTh5ZvjzuqPefdguntuCaVvz9KA==
X-Gm-Gg: AZFdTZdjM8CPNg0ubJeZbkbFaoh/kZRDBfhRIQmOdTUxC1DpK6Ml/HyAXzkKCbpnL8N
 k9CeGNvGl4lyvxHRdJZcG458NZYm5LblAxrqlYZVjN65C5IjF725BCv5EuhIgC5xgzRnN7jq6UF
 IbFx6h2MRmvN5SaRgk13L+zj4FpPmNcZVUSQkU9yAqkE9HhefFVuJziD5zQQ==
X-Received: by 2002:a05:6214:519c:b0:921:de91:baa4 with SMTP id
 6a1803df08f44-923c36f51b5mr92610346d6.32.1796915410647; 
 Thu, 10 Dec 2026 07:10:10 -0800 (PST)
X-Received: by 2002:a05:6214:519c:b0:921:de91:baa4 with SMTP id
 6a1803df08f44-923c36f51b5mr92609426d6.32.1796915409964; Thu, 10 Dec 2026
 07:10:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208120045.GA5393@altlinux.org>
In-Reply-To: <20261208120045.GA5393@altlinux.org>
From: Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:09:59 +0000
X-Gm-Features: Aa3M54rUj1r-NqTqgAC1ToG7K-Re1ymx0HAHdjs_Jtj2LrkE7GfdN4rhABaRDgQ
Message-ID: <CANyhwx1bvcdxLaSSSOko8C8BD-Ou4duEK6GWKBWrabxcU3+V2A@mail.gmail.com>
Subject: Re: [PATCH] accel/qaic: check user_msg before dereferencing
To: "Alexey V. Vissarionov" <gremlin@altlinux.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
 Oded Gabbay <ogabbay@kernel.org>, Lizhi Hou <lizhi.hou@amd.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 lvc-project@linuxtesting.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX3d5pMkQ9Fue7
 EfrS3BObneygsPmBhVWWQ7vWnHrMTGMhkjJZou7Y/FvchbARrs4UsVQAND+i145Qew3liT3XLEF
 ibD9A3UguhGFjeuB1BXOScSdOUMU3Ba00dHpqpN13Ak1rthlok5eimzuk1piz8tTlsY0aTY0u/7
 WXMlFSUhxyJJO0lX+7KntcaxTFRArMemGj74HA+HB5N3QPUYFJV1W2Le0okr0ETLOpBKrYfhGhk
 ZUPd1xqyPM/rybLDZqV1MIVvG00OlcihYAkdjHB71ho5tG1MmnnrVQeTEjty7svKvdN7gyFdVTz
 mpDyLYCZ39MTlkklKgBqjQS00g+5zu+M0jBvrdJiaytshDwa5hFrO20uuPNKZHS5MiAHJ8dI6JE
 u1Vo7tDvXoWCuL9TeUATR9akRS9c5xLkPwE/D35q+Ba/9H1SByytzbibvtvSd9E/IOTimtja56h
 rkUsZNIWQ2RHtz4EsvQ==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ac0d3 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=bH78PYQqAAAA:8 a=yUOWWSftkAYEP_52jpQA:9
 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22 a=TrXR8j8ql9YpJ1_1srv2:22
X-Proofpoint-ORIG-GUID: L9lpmNDCoCdug0IjF-7x_0utvXH9rFjG
X-Proofpoint-GUID: L9lpmNDCoCdug0IjF-7x_0utvXH9rFjG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX2xAC6bQaifu1
 ashY36Xwx2iydTPeU90EruyU8CDj0LqYicB4DiEz/BnAFYG1doCW3SaS9vkFvByGjm9joK/VAvs
 yFmQnRxCqzhYpDvzwb4BKhBxh2k0z50=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100060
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

On Tue, Dec 8, 2026 at 12:00=E2=80=AFPM Alexey V. Vissarionov
<gremlin@altlinux.org> wrote:
>
> user_msg is dereferenced at least in decode_status() later
>
> Fixes: ab243f74ab40 ("accel/qaic: Address potential out-of-bounds read in=
 resp_worker()")
NAK. As Sashiko pointed out, this will cause a regression in the orphaned
deactivate path. user_msg is NULL only when orphaned_deactivate is set,
so decode_status() will not receive a NULL user_msg
