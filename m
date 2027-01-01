Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A05606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYCl8FAm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7838910ECBF;
	Sat,  2 Jan 2027 10:51:56 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2F6110E478
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 18:58:31 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4f157907a7dso3601841f8f.2
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 10:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798829910; x=1799434710; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ul1BzlbI8TU+PM7CmAPXuR+PoD6R9bP1XeA0E3PZiII=;
 b=zYCl8FAmjunGFKg9W+WAkQ5/xZtbIUuxHLkirZXPHEtfyT+ghP4K2b6GR213mwI+de
 bKBPAWghmTtJKBXwsri+Hbq5Sn5UO/9mWdpqwWPlsLiut+0IkcLvToM5rgrHx9xcu3ln
 U8NCp3yycSTlOj9zgphL+DRByYd9bIGOtVEdHHe7/Jngm6DiH8cON4Vo6BFMVGmhhtCU
 ii1l+rhFzWU4rHtW5Hkm6J7monqhHI5SIEyn8o/+wWe1yX6/srvmQcT5vFa2/XjPKbSY
 hOGZ3uGkb/ek0+dXQGLtSFqb3PFeCBIg4+QTp64hLZ3f1cjVaZevwhJC+ekWGc6EC9fs
 toUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798829910; x=1799434710;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ul1BzlbI8TU+PM7CmAPXuR+PoD6R9bP1XeA0E3PZiII=;
 b=CtGk77o2MMIiTzD31KDo8WDvyhQYfNplW0zDu6aBh0j8QRljf6iTFU1M34DK6kRCDX
 07BITI19b88HTO7oa6HCypslTsIpQr3vWYT0dpHGIelgG7suWcZyFRvrKUW/EzddR4RR
 mFqeN5JG1A5e0bLQYW2fFm3oTbR55Y7JkzLk8GY7wrUH00tkT713HUXgTf2RgE8YzxIq
 DDN672AXGpMOh1TslmktqaGOt/SOELsGtC2086/bYldxmPHfOuQwWcKtsNQ/L0IC1JZD
 D9MC/9V9CEt9Knttw/VUB2AzOx0bQlxmn2Zlqk3q/ncYCxnkfJF8MuNEvwMtES7MxdUT
 Lm6w==
X-Gm-Message-State: AB4q+uEfpH4+zQvLZH586Ip5yCSNYN457MLToW9II1Elk0PcTYtbmWOK
 ngeTI3xxpomkTIszQmHpmtB8zkEKqpWEwHngfWjlOHGkRX+2b75+o4Ed
X-Gm-Gg: AZFdTZcih5zPGk05dUJugqyUdv6upjC+dhukhXRjfiVy8EVVYsMUQdEFYzAogOuApPT
 RTujWD26GUmu+j6ZBo/xneJ7iCg9fl0V0LvkQAqxximsPuaKrIPlgm3vMCCa8+/79eFln9Pnrgw
 YJ5OwpPseyn76YD8yY67WW79WhJmFYbnvQblxQxKUMN3KYjprjOh48HbcpYmuyWpmVEBnladfzb
 KVSIvfO07kdF/xN2kCk6Hu3f0jFrDm9N3SPsv8u1Vijr/A6WLP/EefgXfldfugIz6bqQ2sHV8RU
 /8UQZWtbdK7EcMGMqu1ExuAQ8Wqt/rN32BwnHmk97+5oXDr4zR+70axMGJHfb/q8wjwV4PH57ls
 G19GFPuTK8tnetusmSn0sgfN5z4FV9a7cRrcFLDMJks/swwqjrbGfO1qsvb8B0huWtfW1KxAMBM
 a5+I40QZBttE+bbyB68d8QSelHLNganBPdSFn6S9liL8WJepBReXYtaxoapei4iLfq66cxgAkrh
 lI+YY1ppdJIozJLdvqhJwdALrJW0dYiDj5hnaFQhHeVYAS6lomRvNSMXY5w4fVzhqnQyQ1GPQrq
 fEHAkuClSi8B5hBtowFAPMepKcyUHbi2/I/Z4qvAryMf+dj8XnQFRaL/PJui+TW144K6sIeZr/i
 64q4nDzpvKy/w/tkA6FzuS60HAVq0D72GGKgWHs+hJM1DjlxuE6INaVjjq50mVy05vY4QcMZBbO
 ltX+d8lAHEEfCEMukH9uD0sLm/yBG77okA//opgIGunmFERACaulpBStC9LmjW7hUxfcFr0HqGk
 zLbnQ6RRHNBeCb/CKpsB6zn6s8WNA==
X-Received: by 2002:a05:600d:2:b0:4bc:d9d:530b with SMTP id
 5b1f17b1804b1-4bdcf8b1af9mr399713665e9.23.1798829910146; 
 Fri, 01 Jan 2027 10:58:30 -0800 (PST)
Received: from localhost.localdomain
 (p200300f4af3bf000c813c5f2bfb2feb9.dip0.t-ipconnect.de.
 [2003:f4:af3b:f000:c813:c5f2:bfb2:feb9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf3baa405dsm384603325e9.14.2027.01.01.10.58.29
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 01 Jan 2027 10:58:29 -0800 (PST)
From: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev,
 Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
Subject: [PATCH 3/3] staging: fbtft: fb_upd161704: use usleep_range() instead
 of udelay()
Date: Fri,  1 Jan 2027 19:57:05 +0100
Message-ID: <20270101185705.34878-4-adityadhruva2003@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101185705.34878-1-adityadhruva2003@gmail.com>
References: <20270101185705.34878-1-adityadhruva2003@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---
 drivers/staging/fbtft/fb_upd161704.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/staging/fbtft/fb_upd161704.c b/drivers/staging/fbtft/fb_upd161704.c
index 7288140e7c3e..94ae5bbf0547 100644
--- a/drivers/staging/fbtft/fb_upd161704.c
+++ b/drivers/staging/fbtft/fb_upd161704.c
@@ -32,27 +32,27 @@ static int init_display(struct fbtft_par *par)
 
 	/* oscillator start */
 	write_reg(par, 0x003A, 0x0001);	/*Oscillator 0: stop, 1: operation */
-	udelay(100);
+	usleep_range(100, 150);
 
 	/* y-setting */
 	write_reg(par, 0x0024, 0x007B);	/* amplitude setting */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0025, 0x003B);	/* amplitude setting */
 	write_reg(par, 0x0026, 0x0034);	/* amplitude setting */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0027, 0x0004);	/* amplitude setting */
 	write_reg(par, 0x0052, 0x0025);	/* circuit setting 1 */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0053, 0x0033);	/* circuit setting 2 */
 	write_reg(par, 0x0061, 0x001C);	/* adjustment V10 positive polarity */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0062, 0x002C);	/* adjustment V9 negative polarity */
 	write_reg(par, 0x0063, 0x0022);	/* adjustment V34 positive polarity */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0064, 0x0027);	/* adjustment V31 negative polarity */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0065, 0x0014);	/* adjustment V61 negative polarity */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0066, 0x0010);	/* adjustment V61 negative polarity */
 
 	/* Basical clock for 1 line (BASECOUNT[7:0]) number specified */
@@ -60,7 +60,7 @@ static int init_display(struct fbtft_par *par)
 
 	/* Power supply setting */
 	write_reg(par, 0x0019, 0x0000);	/* DC/DC output setting */
-	udelay(200);
+	usleep_range(200, 250);
 	write_reg(par, 0x001A, 0x1000);	/* DC/DC frequency setting */
 	write_reg(par, 0x001B, 0x0023);	/* DC/DC rising setting */
 	write_reg(par, 0x001C, 0x0C01);	/* Regulator voltage setting */
-- 
2.54.0 (Apple Git-157)

