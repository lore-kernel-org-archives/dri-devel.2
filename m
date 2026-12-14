Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E6D606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pQ/5TTA8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hEBPrYfH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 622DC10EA68;
	Mon, 14 Dec 2026 07:18:32 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F28E910EA68
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:18:20 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE3f3NQ3800005
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:18:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=vVg45lveuLGuvpwfCVEnh0
 4bmYxDDIuSZeXgfkHTk40=; b=pQ/5TTA8GKQFM5cXmfKztXs0+2DwIWTSE3uh9P
 4nkTqj3s4PbzCKPLigxXe8OFfSBxpsuZzWH6+C1icqCe9OFS7b1cf7lmqcJtqwx6
 jiiJwjPpcwoRBxTdWHvg2FA191Iwp6sHjmayr6dIE14wkL9+wqo/k+l20YOySQ+Z
 ZewK+khrL/2BWq3vwSv9EhFQB0gpL5RoZLmftBU0Ackrp4TnFI+38aHq/HfPR7OQ
 AtXdkXo7hFriYNcdnRXWgXQrYLDHV5nY6Wuk4sXr+WJNv5g0NdOsf+bV0ACU91R7
 9PwA+wHZ6blqXAArZIuCjHsNbLAIA4xO4O7D/c8NRfIjGSDw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsh1a7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:18:19 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-375bac6bd21so3822152eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 23:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797232699; x=1797837499;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vVg45lveuLGuvpwfCVEnh04bmYxDDIuSZeXgfkHTk40=;
 b=hEBPrYfHcgB1JfAmKmDZ5OO+tuqWPVKCp1UADTQirN9tLHObWMEXg/pMig49thxs7g
 8zti/49/Ljx59FJk2OtjlX9Yor/gYvs5SI4T3ua2j1uELWPSsJT9w3J4tK7es1GnrldX
 NaZdWk0hPwThLMlno2nj5RTGmGR+fwLBV4kH8JV9XteAXOhR95EYq9WMuRRWabHZ58lt
 j4Jz0GjM34opURjAGBnm383+kPD3j7pnoIp6VE+W9qGYJ75LSjY0GuNvzWEYQeGgyObI
 s5g1BSh10uNDbZSNA/C1Kz7/8fMxeoIuP4/fP1b9XGNFii8ikJ0KnATX82COJ+uJsZaI
 uBjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797232699; x=1797837499;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vVg45lveuLGuvpwfCVEnh04bmYxDDIuSZeXgfkHTk40=;
 b=nUv7+/usg0uUzYAP7f1Fe+soOlSJWK85v1B2Oppt+w3/03aIdL8bMN26eCs8mBX9Cp
 6wQVRBGSjXrEN4sbZ/1t/ex9ESCo9O//O+QM50GcoikES23N+1bGB6uPj9IQtdkNV+x2
 PIkSQUWXOsERCLcBQ8azkRVkIdRJt3B74lw8gEoUKCASC7BGzTdPbiYvSpBTjK3pWtY0
 wWB9M90vvmDvx19eM0aOQmlmBmvLKJ6W6tG850Rr+9cocMEIQ3tW+YE6ufn2S6KrfrDY
 JV+E01M61VzyJh0Ny7Uz71r0asg930gyv3tvLqZeQbqB8HzWd8pj/VzlayqF2ZA/J1+H
 /nRg==
X-Gm-Message-State: AB4q+uHVNkxpz4c922WiKp0NW/ufIFsMnULZ6LTFcgeC2bZubI2iBiOk
 Vfiu0N+RrZHn2AEE2yceR3xN67bTYZ+dXONMRXo4gyr85P9ElPb+Mn3tFs204jS0fo1o6c6LuJK
 eIC9S5nQt0kNtdHLqMpNCMrXebWEnl1x7fr8J4DljjAGDLboTU4vKclpeCpdBfmBGaad+1vI=
X-Gm-Gg: AZFdTZeZErPplTjE8st9t1rvrznsqoruKjNTMtXJXXrK6IuIBxW0R+ci6yKzQrOmbvZ
 eKXNxVfuk4jZ+HjMgvYsPS1++xS1R6kUg7AelmPgcnKy1OHDZe1foSw82ZxZt0tmsq/PwXNpUbN
 fudsETVxmy0ZA90B+hvFJCYgX0HgDKhVVhe1j2ChI6FMJT88HXAV0HtfLML+HtZdgkZK7zL4wbc
 nFG7osoe/31b+WjOIP+VbU9ZpnCixXl6YBYkedY9lPNjwIpN+zRZpdRPGlIeR2JFJVk8ke3mmsT
 Fa6YD5EJTKClBkkfZvVYeu7xt+T3VT7fnGaL/OJk3EKQeT0ZWEcAiugxDbV+3A9Qbvu59c3cdJf
 7fWiA7CpKZEFWATrr3x4Wn7tqPOBNgbrSrioFPZYoAGx5G4bp3WnWF0FOVQmamxyqlcMXxGe6Fr
 y8MhoNqAO9Mo4RMDVQT0i77Oa7xWgpKVboVtuY
X-Received: by 2002:a05:7301:fc0c:b0:36a:2f6c:490e with SMTP id
 5a478bee46e88-389f4879bfdmr5673259eec.6.1797232698816; 
 Sun, 13 Dec 2026 23:18:18 -0800 (PST)
X-Received: by 2002:a05:7301:fc0c:b0:36a:2f6c:490e with SMTP id
 5a478bee46e88-389f4879bfdmr5673241eec.6.1797232698275; 
 Sun, 13 Dec 2026 23:18:18 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758ec66sm23461674eec.8.2026.12.13.23.18.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 23:18:17 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 yuanjie.yang@oss.qualcomm.com, tingwei.zhang@oss.qualcomm.com
Subject: [PATCH 0/2] arm64: qcom: hamoa-advantech-som-db5830: Enable eDP
 display
Date: Mon, 14 Dec 2026 15:17:05 +0800
Message-ID: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261130-hamoa_come_edp-75c538bf3b11
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfXzTeSmKHncLx5
 uDdRoDGK65/tkUog4W2zlKYOmhAA+x08fiCSxXo0pvprbQC7n4v6glvC23vaYcrqQrRodW/OO8O
 aR2tyYIZzCxvMFVr1NC1bh8BzkhhTzA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX4YQJFkh2F1F+
 nIWbKaqP0mVFfeJELdRXvQ+mGO7nmbZXekkO1pD5Lj2pFnOOmp/ek/FugUNnu+3ppAG7DD0y58O
 m+oDIpGz8li0TF0VA1ls+lJIXCO+uqnQ3QRPLpj5ObYniCeWak7P+n79TDFbk3RQt0xUoUDNVQe
 Xh1Vm9TTWoH9uEKW9yY0mgFJL1DQkObGmSJMmwHQvC+gukc7YJXO10KxMDNiciZhoPn+UanDh2K
 wPJIgQmPD1veXPksV+7rllKzFYxrFlyWGQsBEP4F/7jN2NBZ/RSu9zH6aMrZMDNxj42XSYQxJLN
 cgk+NzTkantLysdN22pHO2Kw3pbqB2sEEe2ZPfjOCK8E8vgZb6roWyr+qp4f20dKi/r+JSdeAZq
 3f9eHMwiZS6fR4S0iYa8Cxic6dyg0748Ldru4OnNagA29Q2wjTb08EJ9la70oRDdNL/oPkNXzN2
 rSEB1YHEWBUMNf0OQ2Q==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1f983b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=FArfFA5oTz9Mdx8rLAMA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: DbyRSOxutWdgqpDcnemu8VbHT3-4rk7t
X-Proofpoint-GUID: DbyRSOxutWdgqpDcnemu8VbHT3-4rk7t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140028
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Advantech SOM-6820 routes the SoC eDP0 controller (EDP0_TX0/TX1
only) to a Chrontel CH7513 eDP-to-LVDS bridge, which drives the LVDS
port of the COMe connector on the SOM-DB5830 carrier board.

Patch 1 adds the CH7513 panel ID to the list of known eDP panels, so
that it gets the generic delays instead of the conservative defaults.

Patch 2 enables the eDP0 controller and PHY, and adds the panel supply
regulator and the PWM backlight. The backlight uses the PMK8550 PWM
output, which the CH7513 passes through to the LVDS backlight control.

---
Yuanjie Yang (2):
      drm/panel-edp: Add Chrontel CH7513
      arm64: dts: qcom: hamoa-advantech-som-db5830: Enable eDP

 .../boot/dts/qcom/hamoa-advantech-som-db5830.dts   | 89 ++++++++++++++++++++++
 drivers/gpu/drm/panel/panel-edp.c                  |  1 +
 2 files changed, 90 insertions(+)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261130-hamoa_come_edp-75c538bf3b11

Best regards,
--  
Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
