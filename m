Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D12B606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TkHbkmm+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EYIyWDwL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A663B10F75D;
	Mon, 14 Dec 2026 15:41:15 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1330B10F761
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:41:04 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEDjsC92324247
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:41:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=uaaTZKNfVsGNFdigz167Tz
 EkOVPY+xSkdxwUfqwdpME=; b=TkHbkmm+aTFCoQ5S/7Wz5jZuyr7Ll5/fbp8bql
 bXCW5b++gzgRZLr+AjJzDfRvCtyFh8iYNFLiS7X1edpm+p/J68JEYOlALwpU+AXs
 bXLDHUhv9NkkjtoraS7Jn6OpJTuSle4EyTBSF61a/qOG7VKXoiBtICRScBLhC4ln
 YZRzs+PHFJ++Jh1S020mZ9tmady8gXzqC+Dm7BtgtyWfF93qw+PqQjAnSdBXTlzm
 SqDi1n9Cufg5d6h1XbTwHUj1DGm595fJratMQn28P06qLWc3Ff1iL7S4LeQYD5Jj
 eeDPIP61/buBA2Q5ZeV7mxfj8a7O6o6/1o1+iq1h1qYaPsWQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1rn5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:41:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5383d650f2dso69973131cf.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797262862; x=1797867662;
 darn=lists.freedesktop.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uaaTZKNfVsGNFdigz167TzEkOVPY+xSkdxwUfqwdpME=;
 b=EYIyWDwLwiOgLcDpGcS1DfaTk2DqS2W6yZElNUW4ZAKIpG3O/RJqFWBJScP00Goqrj
 aYqWQBKDokGSUs4VA6yOYQANHXc+8ahhXkc6esqDXmbDFepRtpDg13oVvY3wI5Ub/Bl9
 P6RvF1o8jJNHh84tGGvrPxcCg+wmf3JrGeMhK1YXc3vEAXg9cvUJoRNcTSGOXRa3ZjGL
 0Gr5YlmNAbr/7v60IE+AGkPwamvVNhNoF0qdYVK7QR9WZCXe6MA66nkyi8CsozCBzK52
 Dxr1WDaVtZpTqTvfMPef5CLT5a41IXl5fPzsI/No2TdKnUlRjQIvmyNI3hbBI99oNgfe
 n/1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797262862; x=1797867662;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=uaaTZKNfVsGNFdigz167TzEkOVPY+xSkdxwUfqwdpME=;
 b=H3GRkPGv+O7nxVazWjpWB9swTNU9Mq5sMo41cOuO7KQKvQgnR807tdXu20raGHo3VT
 1/JGnow+K7wLzAy3ClFcCbOxRP9DBsAF43S7zI+fZJVkAjnISP4ccokrm6pZx3g6LoSA
 pNCV6nvjG9kAxnDa0goHBKeX0Bz6aYmugYNq76ns7cKyQQresE8Er6SNG4Cw2h00yL0l
 fkJuJal8Ah9nZt7nIlydFmWLqAncPPj06vpiwdaSrOEdElAHrjOABQ2fHyubHeKAPkFC
 wUrafD2+IVU8Tp6Tlw0CUv/Ch9Fyy11FJIuTio4xOH1wIwLKLnlrlg7b5ESxkp5pn3RR
 YXYw==
X-Forwarded-Encrypted: i=1;
 AL+hErFjTdwCW6pLT+BcWAZoUChlJWSGnR8jy5YZo0Yi1oOwfMFdp8jy6Zs6dDwZj9nafEmy0mmwC5g3Tyg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+4ZrQlE8PhZ4bQpvvM5tMxHBIN0p0FaQC5r3QU/k4KzbwZg681
 ahviAPdexAHKOfPE1NHzJB8Tr55jzaUaTqPKCpNW1L4vMoLcAboiWumaGct21HnhfYxqVZyJQy9
 0SJfbs546tWG1MPABcUFrCQCHSCARmlQt/jkMNVrqDvBYwE0ktW0+XAGnBLyOCH21nHPGNzY=
X-Gm-Gg: AZFdTZcfda7sVVUp4IqNUWSBEXscv5vbu8jy8yqyGx3V/MOP6c+miv6Fdo3KBlodS+3
 FoD4bis5nt754bWY7ZQl2IQpetRZ4AYTfylzHCLZebW2HcXQjJTQ3uoW6/VkwEcUIuLqQTExU8r
 nQauNySeZ2zN73FeN4uf6zi2Jwc7eWuKfXqYwLtvEHYEYI3uZ/TFwGLe0Ohvki0Nd35iN4EnVjX
 zIMs/edUwe5QnuphrbdyeTTS21uoL7GO7Wky9scXkf6Uu+4tNp3Ctbjp5HTozDHCX678LMzwLK6
 ANWE1ru6DsfVrjP9Ua46dry/LHlja4wl3Rw8YJRz9amfZ3eMsLV75DzSjSetOJgK1UDoJimZDUD
 Q1+0J4mNLwStRGjaTk5ikEDCw0TOKEtCeceMtLmd6LjMeDy/yeEBcBOrJHzRo9pB200SV3fsvaV
 iLFAauCMRXL3w0WuewatDr9SmTQYMmBsZYqaGI2pgoVX10A9ro847njHH7RkzEGsPz02/yhODhg
 A==
X-Received: by 2002:a05:622a:1386:b0:55f:62f7:6260 with SMTP id
 d75a77b69052e-55f62f76539mr78556601cf.66.1797262862065; 
 Mon, 14 Dec 2026 07:41:02 -0800 (PST)
X-Received: by 2002:a05:622a:1386:b0:55f:62f7:6260 with SMTP id
 d75a77b69052e-55f62f76539mr78556061cf.66.1797262861438; 
 Mon, 14 Dec 2026 07:41:01 -0800 (PST)
Received: from brgl-qcom.local
 (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr.
 [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae4e83sm323545915e9.3.2026.12.14.07.40.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:41:00 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:40:55 +0100
Subject: [PATCH] misc: fastrpc: hold a user reference for exported DMA buffers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fastrpc-uaf-v1-1-336423ccd663@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAYOIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3bTE4pKigmTd0sQ0XVNTEyMzc2MTMwNjAyWgjoKi1LTMCrBp0bG
 1tQB3+/ReXQAAAA==
X-Change-ID: 20261214-fastrpc-uaf-554267346030
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1693;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=AZ7lxEhz503ANzsQ3CWMm985WKoEomd7WMjOOHZ89Hs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA4L/MvajXCYyBslXaoh+RKf1NTs44o+j5q/T
 rXQILQegAGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAOCwAKCRAFnS7L/zaE
 wzf7EACXzRYc/RVDJZPuMfVZ3x4TZLUYPUG08ZabukVUSXDzaWu1rGiE2XjzqO8jZ8UL49QXA4N
 0aSTOpuTEiw9IaBWnToiKDYeIxw4qByJGjT2bgsURUYd9IvQ8tPpo71znVoLZKN0J0uCBmV7Ei5
 pRr3ZxlJu2r7VmktZ+9s+DTEyEIigGuMfjKiKsUO+5CZwETDPV0KBTPnsHOW4MeIH7S8jO4hIda
 4g2YY/aEoZHXw1sLPl7uEN3qBIUhxAcl7rAJ4f6geYKndbjySOHh/THLkhh6hp4R+bAuMz5gOYo
 ltw3lw4VqDQC9x9dPWHOg15IDj7uWkZiknNtqKX0lty2612W9J5h/BuXtxTTLIC62hRHb+PRd8G
 eGcBfYmUD9Ly3e+p1ZHmjq9HIodBE6JA9Ln7I+YN8KOD/axuiS3DII4A9HLjBuo+u0cQJIiYD2C
 S09AxBA51InW/JKIT8zRilPvWuVyqsiEex7lDxZpqpL6c3eZ+/BbP8vrATvkqGy2C8toolhMW1u
 uzAIvTeiNMQox5v+VzTRt8GoeYVFs0411IitlXIfB73WVqXw+Pr7uddTMo9vbL/xmkewLOdpjKl
 sEQDHeQdsN58+KfLDUvFwWSKnB+WPj+zRef2Ty4/H6yyIIySxwEjZZavydLS8+TNBYggAwxn2fh
 uLWNXs7S5PYpFMg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: KeyYYWuzwStbKpIGbhCZinrDPV2NwXdf
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b200e0f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=dZ6x-4DbMTBakphxtDkA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: KeyYYWuzwStbKpIGbhCZinrDPV2NwXdf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX2ZoC4N6Epo1G
 P9esiCJvGn+rozLPcGwo20K/88zULKzrWqdkKqxbJAxU7D6qh4LQn+ja++Z1Yy3mmqc9ZK4efzh
 znLlf4LY7xAV8Dtton7CWyZyL4ECKCZkpqRD7YZsYFtXF+fRXyI8nYu2PhlE2ktlgPyUpddUOUY
 KcvKQqF1LlhD8eY5a4E+L0+9/eBDaTYB1LqmsjYgFPzNqXMaJshhzEo6oNr6WlZOMK5QnaXy3KK
 cmvFzYBHjo9V7Grn/WJiWAJBkG170PZdcKjQVVByZF9rIAebHYcFkkNxa5Lw1P5nyuxQbs2rIIH
 LLqCMrkOYT910Lpfjqrn+JrzC1e1YSbYnpamfEvXC0wZYNLrHnZrOjAaIvKRhGYL850XtMaj2KJ
 O2mxamlvriDuuJREPIvHGyLLWkf61CvfBeh9xqT8lXre+rLM3laHmNH4JvmPt21dc0MYYZ2Jv4x
 +e3miKa0MBr9qGZFf0Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXyZx9uw3KlNJf
 WrtGI1iuffK+haJPQIzhLF7fw7BpP6/MQ3gV8wJPWMBzf8GPTP3ghZvzK8qMIdgZXu2L3J8sduE
 VhsbqKI9Yc8dWioDRr8gBXjWu85vYL4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Buffers exported with FASTRPC_IOCTL_ALLOC_DMA_BUFF dereference
buf->fl->cctx on attach(), mmap() and release() but don't hold
a reference to buf->fl itself.

If the device file is closed first, the dma-buf release results in a
use-after-free. On Seca this oopses in fastrpc_release() when a CDSP is
stopped with cdsprpcd running.

Take a reference to the user for every exported buffer and drop it on
release.

Cc: stable@vger.kernel.org
Fixes: 1d94ce8996d7 ("misc: fastrpc: Add support for new DSP IOVA formatting")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8d7501db44e7441613c61c63b6e42147..7ac72ed57c729badbb279ddceb4e0bcf8751dfa7 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -871,8 +871,10 @@ static void fastrpc_unmap_dma_buf(struct dma_buf_attachment *attach,
 static void fastrpc_release(struct dma_buf *dmabuf)
 {
 	struct fastrpc_buf *buffer = dmabuf->priv;
+	struct fastrpc_user *fl = buffer->fl;
 
 	fastrpc_buf_free(buffer);
+	fastrpc_user_put(fl);
 }
 
 static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
@@ -1937,6 +1939,8 @@ static int fastrpc_dmabuf_alloc(struct fastrpc_user *fl, char __user *argp)
 		return err;
 	}
 
+	fastrpc_user_get(fl);
+
 	bp.fd = get_unused_fd_flags(O_ACCMODE);
 	if (bp.fd < 0) {
 		dma_buf_put(buf->dmabuf);

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-fastrpc-uaf-554267346030

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

