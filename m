Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FB5606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnSi+h22;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QMSJyxKY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C7791131B6;
	Thu, 17 Dec 2026 15:30:20 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 85F1E1131B6
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:30:07 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHFAslt896408
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:30:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 9Gf+A3kSoXzeZAZ5v/P6N6YDenueFIau23C9LDZ0TbY=; b=RnSi+h22PxAA6OT7
 mkzLPFuX2kyEYdhqw6rrA4z5yCY38DFltVyjiaSbLtwgki3SAJkABJpTMvsB0mYA
 PfwzKtqcAUfeL9efAO7z+331pMXiIxVEWjboEiIbpU4br8Tgl5h9CO5+mS+tWKZd
 5+Zcmock15S20w3PnBqoBsH2JT1f8fMHejK01mBNpQpk0N09M7U87CNb8oGe+lBx
 P3AoctD+NiaJLdWv2oBF3cLWQm9T/aeVI2/KgFdVsX57CyZRFf8RfCngmY1zDsc3
 GzjLFX4YjhPkpASUYBTKOpcOGC3eyBVWDciispUX5/Makms0Nu3wyj1eeTACUrBo
 e2DBLQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmduns5g0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:30:06 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-9a12a8e371bso142388241.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797521406; x=1798126206;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9Gf+A3kSoXzeZAZ5v/P6N6YDenueFIau23C9LDZ0TbY=;
 b=QMSJyxKY2mxp0tevxCZ5B/09rnPIMtKc68E/H3pG6Wo9eiXWIKUvRkFyojOK2u0xPF
 Al+c7oFQG/Dg/bQaKzwL0F5vWfBzm942LWRfZwSOAwO9LVyxrO+uw7IhqmWVrvMBS3dk
 3w1NCebaKsTjVBKAiV93Bw37UuZu8uQZaTi6Vwn07xujr1C5mVguJwbHvydx6C89Y4/M
 rmP2+i8lvymVOynGFCN+HjX6hZfu1Y46XpqlF2SrrinYuzaq6dF7wHsQh2CrxHlgevzR
 bawAOe5/ZfiwDEyQSO8feJ8UjzWsiHm2TJ8nMgUb+s1YP+PqvxbfqnnW3MYMyQ0CCVbD
 ZzbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797521406; x=1798126206;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9Gf+A3kSoXzeZAZ5v/P6N6YDenueFIau23C9LDZ0TbY=;
 b=2HeTB7eUVoAa68h6bfgBz/sB80WhFowUIhI74gPq4DzU/KtQ0W4Th/PWvjfhLcP/Wx
 A6R59wMZm6es40YrBCMwXeA5Sgvf4+0v0SJMEy3fYQfqezybxe8447CxO5OI9KDK9fum
 d8N14FQHCv8EFtBe+lPCLoKogBpuzKUygq2Edjp/MxbLmbfU9pufm7avrErvpCeuFTjQ
 AGLPuTevMriI6OHRvUAkFU3I2lfRkJb7j6X9Ce/2Y6lU5vN2OMFF5IoOqKesThvZukpV
 QpY6EMfO6sFWdUOGkadBkACi0mfcKnqHongvWOIKRYM3bb47jD3n6Zo8+FXEWJMcDRkx
 /XqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHKkdYc+dBoFbuAsKlMpXdq/CeSd18cpveGQwrqIe40yDWSHutdwh62HWPioOZgLmPntlsaoTrNGV4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEL4Zrj7js3qH3M0/Y1s96thkTGncLyySz+InekIq2l5kWEGHJh
 gddsOYjGxwD1H3ctymU0GjCMWKwykNKOYDp8Tv4xvLW7F68X8jRH46SrClRPyoyK1Ln9yFbbIs2
 2rTpCKXuhuIuz6khiYkowwshl/FXkl81j6w9Tne+FRlqGeSGErSYgCCZgZWBToqr8Hv9nb2Q=
X-Gm-Gg: AZFdTZf233EXOug9mas5hhAJ/H7YIYZDK28xpdVl10nTiXS7rH2pMNtYPjX6vH6e8+X
 +WygmV+vmcmakWGaVPzgX2/Uh7WXwf6d+Kl7w97jH2K9i1A2yyNHKRtbbHzqaovTRtih8p9COQZ
 QfWMLd48KcsFesYnbTss5s5YVfafKvNGmDdrWAAfiD9RcXjNleEhvXFD3+qqzlim610lwaV3hgl
 F6FWcEiKBFGgXz5NW9b1W4mWpI380J+vXE2IR+Qoldw09KehqO+y6+53sfhB4wqGNP6tHW+qu5E
 YoZhx8KxGUSYEf9Vk6DW+p9D8RqbMb2Ip8yNROelLElxUL58XJlvaGTvH7qFD/eGwDil+6zLPSH
 yMPQUK4VURjigIqLNneWpcEOni9GH54luZNPnHSkGDP5EhIhdDC5sboXWiBrlOXTZSxnajnUeV6
 4nfuF69765SF2AS+9sguLhZsYtJZqJ6HzQPy88KgyzMhmrNjM46hWoMcoij83MObT7ffrs8i3ma
 w==
X-Received: by 2002:a05:6102:a1cf:20b0:7dd:76d0:3a9b with SMTP id
 ada2fe7eead31-7dd76d045d4mr382413137.29.1797521405925; 
 Thu, 17 Dec 2026 07:30:05 -0800 (PST)
X-Received: by 2002:a05:6102:a1cf:20b0:7dd:76d0:3a9b with SMTP id
 ada2fe7eead31-7dd76d045d4mr382355137.29.1797521405396; 
 Thu, 17 Dec 2026 07:30:05 -0800 (PST)
Received: from brgl-qcom.local
 (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr.
 [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfe1070sm263171105e9.15.2026.12.17.07.30.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 07:30:04 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:29:58 +0100
Subject: [PATCH v2 2/2] misc: fastrpc: pin the module while a device file
 is open
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-fastrpc-uaf-v2-2-e2a0130694cb@oss.qualcomm.com>
References: <20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com>
In-Reply-To: <20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
 Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1091;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=U8v3M56dQDOr5fbYcU7/JVUxSCaECCsaEwvasNyyvEw=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrI//3dAfQ85pYyfaEzR6nCZPodFK7GjgNcaz3L
 IRUhZilGIWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayP/9wAKCRAFnS7L/zaE
 w+vTEACv6iuFEWBRw9oVdM2xuwPZ8G3F5XGKaFTYL2gB7I3iCz3959GrKBocTGctxXOOx8pDl42
 sJvqF8diVeLTx+PyuQ7G8he8TdP+fba4QKa02d2Vs7DskFyvPUO82RNvYgYzfnNTqfyo5K6Hg4k
 ro3HfIoruRl5qYhOdqn4il8hch8BLYcnG2RGk9XU9digtLsZHF8ilXDZpGWKvmBZnFctKYgbxqw
 IFkEugrFCsgOyb4/CzkNgTmviecdEldcpcc2+SkOnR4cqtGHDLBpZgvtT4/IXuy/BS/eBNG4Lar
 gOr8FHO8BOBDGehpH3b2jXnDx/BGNnqjFqGNvsXl/Y2v+bXyvdIV7GCAvyAd47snTvdwts2Gc9O
 VhDnNF5T4v2hieiG4AaFUdrU+9pAb6seq4uoQuX4WqFQa1H9TUCH0kYeKlI8h/z+coikfUvEQT/
 1pkZ2UVxtnpY0kjG6W2Mire4aicaREhXJW1ZsxsU70h3+UUa+wn5dc1tn9jkLr/FyQJziArz+DA
 xsKIa7CGyNMbFhErLdKaiSO6+MGNLZK/Kfiyz4UWBUwjY84O99nS0jrpxV+rsEg/a0i3bv6yu34
 71s88FEAdYd6+oZncHE3Tir6ewc57HZASl9sfK/FEcqHCgQR1xQoF3XeIpzv8D9AkhacXyqB80l
 9yEK27i1qrRTRPA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfX10JQE9GZ64R9
 /xxQ1QcPKehRIA1hvvLEy4foyRBFmu8jOaG3jWQftqmankCckBWZeP82FQk5JkikOeSOmnc2ke6
 rlzrDpFqbh8p7nwm57AiQY8ACWGUtOQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfXzoenpXrS0ivU
 kgcKzzpddOVLJeXjqnwEjiXQHJjmckMs9sf4D6+a1J6RW7athgz/u90Vd0Kogo847sB9xc7qMQo
 7REx2sXjLMCVh3pcvNcx/xlriddkqXnvsBoY6iaLkJ66dse70B2HpYaj/D4C3BAsDlPGbPXEias
 WiN0mB7jaN+xVFV9Tc7KaQ/LBUun/0r1iBZfdbojs/0CWSXsuQ0KWuQfrmzIw0zv1hdTlWfWoZ+
 rZyIQ4SjTX8prCOuw12unk31caxJUM4uoaH8W01fRrTCn8oRAsG2LjKRVCPR0NFwE4EgvJMfTOg
 YcptYeiRv44oE8zKhsmSz1Wt3Jh8DZDNqXb41FUG16uhAY2nzYjGLhe6jj/CdWJA6m1hOyTWHvN
 hRUgx4YhuksvGl4fhrnJGnVMQ2iWbLc8SHYY21hGHT80RICZdSN6D/+PTNh8UJmuXYBri5i601I
 PxCmFYxP3Q704T9jxEA==
X-Proofpoint-GUID: ceF9k7d7-fDleE14jAOxYf-OEDQ7hqss
X-Proofpoint-ORIG-GUID: ceF9k7d7-fDleE14jAOxYf-OEDQ7hqss
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23fffe cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=w2FnJ8ulBEEaZohKi74A:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170061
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

fastrpc_fops doesn't set .owner, so misc_open() doesn't take a module
reference for an open fastrpc file. The module can then be unloaded
while a user still holds the file and its buffers, and the final close
runs fastrpc_device_release() from freed module text.

Set the owner of the file operations.

Cc: stable@vger.kernel.org
Fixes: f6f9279f2bf0 ("misc: fastrpc: Add Qualcomm fastrpc basic driver model")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index b93d441ff033a3102068490f46d9d08c0fe8a0f4..ea6adb265c75907ae204640093a1efd47b11a9d9 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2451,6 +2451,7 @@ static long fastrpc_device_ioctl(struct file *file, unsigned int cmd,
 }
 
 static const struct file_operations fastrpc_fops = {
+	.owner = THIS_MODULE,
 	.open = fastrpc_device_open,
 	.release = fastrpc_device_release,
 	.unlocked_ioctl = fastrpc_device_ioctl,

-- 
2.47.3

