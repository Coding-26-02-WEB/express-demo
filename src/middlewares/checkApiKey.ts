import type { Request, Response, NextFunction } from "express";

export function checkApiKey(req: Request, res: Response, next: NextFunction) {
    const { apiKey } = req.query;
    if (!apiKey)                return res.status(401).json({ error: "API Key missing!"});
    if (apiKey !== process.env.API_KEY)    return res.status(401).json({ error: "API Key invalid!"});
    next();
}