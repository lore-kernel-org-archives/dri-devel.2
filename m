Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447FF606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=L12MD2Ba
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9885112D7A;
	Thu, 17 Dec 2026 08:05:09 +0000 (UTC)
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com
 [203.205.221.164])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BC8010E2F5
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797467569; bh=9ZdZkhWBMFUBW11Fo1OrNRuaRqKMDZ5X7nP/dDSi0Wk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=L12MD2Bavbdjh0Ib1B4Ca9IkS7iImLH2f6ko16bGZEsoQDPw7QBAT26aY3lQNp7+R
 /akyGOKNtC0M0eZ6tUNWWKku+CzTk6W4ViPHXsHN7U3SIfoVejIJ0N+xvz2y5a8bKl
 hITIiggLZzcmShNZu5PwY5PRq4x75nVOVnR61dGw=
Received: from aosc-gaokun3.lan ([113.200.136.254])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id 82F1F635; Thu, 17 Dec 2026 08:32:47 +0800
X-QQ-mid: xmsmtpt1797467567tu2nod2jh
Message-ID: <tencent_9779CE5048D3E2CEBC8B8BE1100F03AAFA09@qq.com>
X-QQ-XMAILINFO: MsXRu/p5kTbfslRr0ggpifGKx5pg7T+GdOaXV9RNq0m52Wu4C1HHMYDIZPWm9M
 J6UjsYqeDNstEH7UH0B1T1GcX1tBEKd6np0Bm/cJpLB2ZnUatUX+fpF+n5opBBZY4pvKO+YVU/cW
 ihD+Q9vhWz/M/EwW3XaNCfEcfejpFByksSmLgWYGPC92RpjMSK0XQhBttp8qVMfz+JorJO5EBQAG
 IsO22A0m3NYqtjC5elchB1iqvDkfA80USnbSqQ78SOs95NUtvnmta1D42qajGV4R6TpQH0eOxoCm
 OT/YRc4WqONQ1fJud4ao/TEXJKI30U+gr3oVQKr1wg3FnWC/zWSAjgr+utG7AESu9h9XPb6JMOXA
 WHLEG1Im0relOxvzPXLX7+e8Kl1ipHhFmktFBzJqYuLRFjclgIO3dsHECYWNRRLlqyWIF/YEHx5A
 VYIEDkHd5PTO+x3EHiQYqInlGUXaYbFuNP+LRXGfVo16n0l+eBlBYE3ts/10MthMp7fCHASKRUG5
 grFFSUqZuyzad1TbpJAF9UYfFXF68RAEZcfNN9EvM2Ds908Lp+DFSkapKDPYQ65jP/v9jm07bOkH
 SEfxzYHoJYlsWZT87hfL+K+9ZuZpoSLP3qlWrSsYE/Oqs2XhUvif+XAJIbdjVmuf/BbhRldIXs0i
 3yNokSq0Dl9jMyZn4SE0qq+IDJKjSLV8TOXSd00cj9HbXhzUGo/46qU+uzligd9rsj9btRC+E5Vj
 i0iWyJ0mwAlE3+NfrmGujTvFLDV9LlyYitMnxQJKv4u9Geh4UUltQkRgPCMv5ls42Bnnat8y3aSz
 YzFg8eGboulgKCJQmbFhrsnhRKovkiIxRhlVjPTgXF8VbBxDRQ5G+PL5EiVHzGfZgqaP6eXcZp3P
 WYC9jcjns76hCQ7ryvcCoXAwY0rURebGCHrB3uq1jHfogF62SFSW4WINITbBprSDydE32bqdqx7C
 JFIhnGfjaMQl8Mahi2WvCIvtFWsa8WDKgKwYZ1N9er+rlzcf2RzXXOXjc8ldRQAU7ZWGEzu2gRSh
 Wl/GU1l+MKLEkfxzQ81st0Mnoy/qA=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Gray David <3059305632@qq.com>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>, Xilin Wu <sophon@radxa.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: cap SC8280XP CDSP IOVA below 0xf0000000
Date: Thu, 17 Dec 2026 08:32:48 +0800
X-OQ-MSGID: <20261217003249.3501-1-3059305632@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tencent_9324A0BD5FEC4C8F34258EC75BB4F80E7105@qq.com>
References: <tencent_9324A0BD5FEC4C8F34258EC75BB4F80E7105@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

I'd like to withdraw all revisions of this patch. Please drop it
if it's already queued.

I rechecked the logs from 25 boots of Linux 7.4-rc6 on my Huawei
MateBook E Go (SC8280XP) without this patch. On every boot, an
unsigned CDSP user PD was created successfully and SenseVoice
loaded on the Hexagon v68 HTP.

I also changed the DSP shell binary during my original tests.
I didn't isolate that change from the IOVA change, and the logs
from the successful runs don't show the allocated IOVAs. I can't
substantiate my claim that the IOVA cap is required.

I'll revisit this with a controlled test before considering
resubmission.

Sorry for the noise, and thanks for the review!

Best regards,
Gray David

